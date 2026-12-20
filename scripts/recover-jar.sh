#!/usr/bin/env bash
set -euo pipefail

# Delayed admin recovery for a jar whose owner key is lost (#371). Prints the
# jar state, blocks mainnet without CONFIRM_MAINNET=1, and supports the
# two-step flow: request (admin), cancel (owner or admin), execute (admin, after
# the delay) and status.
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE SLUG ACTION
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }
case "${ACTION}" in request|cancel|execute|status) ;; *) echo "error: ACTION must be request, cancel, execute, or status" >&2; exit 1;; esac
if [ "${NETWORK}" = "mainnet" ] && [ "${CONFIRM_MAINNET:-}" != "1" ]; then
  echo "error: recoveries on mainnet require CONFIRM_MAINNET=1" >&2; exit 1
fi
invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
SOURCE_ADDRESS=$(stellar keys address "${SOURCE}" 2>/dev/null || printf '%s' "${SOURCE}")
case "${ACTION}" in
  request)
    : "${NEW_OWNER:?set NEW_OWNER for ACTION=request}"
    NEW_OWNER_ADDRESS=$(stellar keys address "${NEW_OWNER}" 2>/dev/null || printf '%s' "${NEW_OWNER}")
    echo "==> Jar ${SLUG} before recovery request"
    invoke get_jar --jar_id "${SLUG}"
    if [ "${YES:-}" != "1" ]; then
      printf "Type the slug '%s' to confirm recovery request: " "${SLUG}"; read -r confirmation
      [ "${confirmation}" = "${SLUG}" ] || { echo "error: confirmation did not match; no transaction sent" >&2; exit 1; }
    fi
    echo "==> Requesting recovery of ${SLUG} to ${NEW_OWNER_ADDRESS}"
    invoke request_jar_recovery --jar_id "${SLUG}" --new_owner "${NEW_OWNER_ADDRESS}"
    EVENT=recov_req SLUG="${SLUG}" NETWORK="${NETWORK}" CONTRACT_ID="${CONTRACT_ID}" "${NOVATIP_ROOT}/scripts/events.sh" || true
    ;;
  cancel)
    invoke cancel_jar_recovery --jar_id "${SLUG}" --caller "${SOURCE_ADDRESS}"
    EVENT=recov_can SLUG="${SLUG}" NETWORK="${NETWORK}" CONTRACT_ID="${CONTRACT_ID}" "${NOVATIP_ROOT}/scripts/events.sh" || true
    ;;
  execute)
    PENDING=$(invoke get_pending_jar_recovery --jar_id "${SLUG}")
    READY=$(jq -r '.ready_ledger // empty' <<<"${PENDING}")
    NOW=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
    if [ -z "${READY}" ] || [ "${READY}" = "null" ]; then echo "error: no jar recovery is pending" >&2; exit 1; fi
    if [ "${NOW}" -lt "${READY}" ]; then echo "error: recovery is not ready; current ledger ${NOW}, ready at ${READY}" >&2; exit 1; fi
    invoke execute_jar_recovery --jar_id "${SLUG}"
    EVENT=jar_recov SLUG="${SLUG}" NETWORK="${NETWORK}" CONTRACT_ID="${CONTRACT_ID}" "${NOVATIP_ROOT}/scripts/events.sh" || true
    echo "==> Jar ${SLUG} after recovery"
    invoke get_jar --jar_id "${SLUG}"
    invoke get_jar_stats --jar_id "${SLUG}"
    ;;
  status)
    PENDING=$(invoke get_pending_jar_recovery --jar_id "${SLUG}")
    NOW=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
    if [ "${PENDING}" = "null" ] || [ -z "${PENDING}" ]; then echo "==> No jar recovery is pending"; exit 0; fi
    READY=$(jq -r '.ready_ledger' <<<"${PENDING}")
    echo "==> Pending recovery: $(jq -r '.previous_owner' <<<"${PENDING}") -> $(jq -r '.new_owner' <<<"${PENDING}")"
    echo "    ready ledger: ${READY}"; echo "    current ledger: ${NOW}"
    if [ "${NOW}" -lt "${READY}" ]; then echo "    ledgers remaining: $((READY - NOW))"; else echo "    ready: yes"; fi
    ;;
esac
