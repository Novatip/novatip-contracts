#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE SLUG ACTION
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }
case "${ACTION}" in request|cancel|execute|status) ;; *) echo "error: ACTION must be request, cancel, execute, or status" >&2; exit 1;; esac
invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
SOURCE_ADDRESS=$(stellar keys address "${SOURCE}")
case "${ACTION}" in
  request)
    : "${RECIPIENT:?set RECIPIENT for ACTION=request}"
    RECIPIENT_ADDRESS=$(stellar keys address "${RECIPIENT}" 2>/dev/null || printf '%s' "${RECIPIENT}")
    invoke request_recipient_removal --jar_id "${SLUG}" --recipient "${RECIPIENT_ADDRESS}"
    ;;
  cancel)
    invoke cancel_recipient_removal --jar_id "${SLUG}" --caller "${RECIPIENT:-${SOURCE_ADDRESS}}"
    ;;
  execute)
    PENDING=$(invoke get_pending_recipient_removal --jar_id "${SLUG}")
    READY=$(jq -r '.ready_ledger // empty' <<<"${PENDING}")
    NOW=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
    if [ -z "${READY}" ] || [ "${READY}" = "null" ]; then echo "error: no recipient removal is pending" >&2; exit 1; fi
    if [ "${NOW}" -lt "${READY}" ]; then echo "error: removal is not ready; current ledger ${NOW}, ready at ${READY}" >&2; exit 1; fi
    invoke execute_recipient_removal --jar_id "${SLUG}"
    ;;
  status)
    PENDING=$(invoke get_pending_recipient_removal --jar_id "${SLUG}")
    NOW=$(stellar rpc call --network "${NETWORK}" getLatestLedger | jq -r '.sequence')
    if [ "${PENDING}" = "null" ] || [ -z "${PENDING}" ]; then echo "==> No recipient removal is pending"; exit 0; fi
    READY=$(jq -r '.ready_ledger' <<<"${PENDING}")
    echo "==> Pending recipient: $(jq -r '.recipient' <<<"${PENDING}")"
    echo "    ready ledger: ${READY}"; echo "    current ledger: ${NOW}"
    if [ "${NOW}" -lt "${READY}" ]; then echo "    ledgers remaining: $((READY - NOW))"; else echo "    ready: yes"; fi
    ;;
esac
