#!/usr/bin/env bash
set -euo pipefail

# Find recipients with non-zero held balances by scanning held-tip events.
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }

WINDOW="${WINDOW:-10000}"
PAGE_SIZE="${PAGE_SIZE:-${WINDOW}}"
latest=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
start="${START_LEDGER:-$((latest > WINDOW ? latest - WINDOW : 0))}"
end="${END_LEDGER:-${latest}}"
if [ "${start}" -ge "${end}" ]; then
  echo "error: START_LEDGER must be below END_LEDGER" >&2
  exit 1
fi

tokens=$(stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- get_allowed_tokens | jq -r '.[]')
addresses_file=$(mktemp)
trap 'rm -f "${addresses_file}"' EXIT

page_start="${start}"
while [ "${page_start}" -lt "${end}" ]; do
  page_end=$((page_start + PAGE_SIZE))
  [ "${page_end}" -lt "${end}" ] || page_end="${end}"
  echo "==> Scanning held events from ledger ${page_start} to ${page_end}" >&2
  EVENT=all START_LEDGER="${page_start}" END_LEDGER="${page_end}" \
    "${NOVATIP_ROOT}/scripts/events.sh" 2>/dev/null \
    | grep -oE 'G[A-Z2-7]{55}' >>"${addresses_file}" || true
  page_start="${page_end}"
done

sort -u "${addresses_file}" -o "${addresses_file}"
echo "==> Held-balance scan covered ledgers ${start} to ${end}"
found=0
while IFS= read -r recipient; do
  while IFS= read -r token; do
    [ -n "${token}" ] || continue
    amount=$(stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- get_held --recipient "${recipient}" --token "${token}" | tr -d '[:space:]_,"')
    if [ "${amount}" != "0" ] && [ -n "${amount}" ]; then
      printf '%s %s: %s smallest units\n' "${recipient}" "${token}" "${amount}"
      found=1
    fi
  done <<<"${tokens}"
done <"${addresses_file}"
[ "${found}" -eq 1 ] || echo "No non-zero held balances found."
