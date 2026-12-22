#!/usr/bin/env bash
set -euo pipefail

# Cron-safe collector for every active recurring schedule.
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
. "${NOVATIP_ROOT}/scripts/lib/contract-errors.sh"
require_env NETWORK SOURCE
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }

invoke() {
  stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"
}

encode_scval() {
  local out
  out=$(stellar xdr encode --type ScVal "$1")
  case "$out" in
    '{'*) printf '%s' "$out" | jq -r '.raw // .bytes // empty' ;;
    *) printf '%s' "$out" | tr -d '[:space:]' ;;
  esac
}

latest=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
start="${START_LEDGER:-$((latest - ${WINDOW:-10000}))}"
[ "$start" -lt 0 ] && start=0
adds=$(stellar events --id "${CONTRACT_ID}" --network "${NETWORK}" \
  --start-ledger "$start" --end-ledger "$latest" --output json \
  --topic "$(encode_scval '{"symbol":"recr_add"}')")
dels=$(stellar events --id "${CONTRACT_ID}" --network "${NETWORK}" \
  --start-ledger "$start" --end-ledger "$latest" --output json \
  --topic "$(encode_scval '{"symbol":"recr_del"}')")

mapfile -t cancelled < <(printf '%s' "$dels" | jq -r '.. | objects | .id? // empty' | sort -u)
is_cancelled() { printf '%s\n' "${cancelled[@]:-}" | grep -qx "$1"; }

mapfile -t ids < <(printf '%s' "$adds" | jq -r '.. | objects | .id? // empty' | sort -n -u)
for id in "${ids[@]}"; do
  [ -z "$id" ] && continue
  is_cancelled "$id" && continue
  if ! schedule=$(invoke get_recurring --id "$id" 2>&1); then
    contract_error_hint "$schedule" >&2
    continue
  fi
  due=$(printf '%s' "$schedule" | jq -r '.next_due_ledger // empty')
  if [ -z "$due" ] || [ "$latest" -lt "$due" ]; then
    echo "keeper: schedule ${id} NotDue (next_due_ledger=${due:-unknown}, current=${latest})"
    continue
  fi
  if out=$(invoke collect_recurring --id "$id" 2>&1); then
    echo "keeper: collected schedule ${id}"
  else
    contract_error_hint "$out" >&2
    echo "keeper: schedule ${id} failed; continuing" >&2
  fi
done
