#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
: "${NETWORK:?set NETWORK}"; : "${SOURCE:?set SOURCE}"; : "${SLUG:?set SLUG}"
require_contract_id
ARGS=(set_max_tip_amount --jar_id "${SLUG}")
if [ -z "${MAX_TIP:-}" ] || [ "${MAX_TIP}" = "none" ]; then
  echo "==> Clearing the maximum tip amount for ${SLUG}"
else
  [[ "${MAX_TIP}" =~ ^[0-9]+$ ]] || { echo "error: MAX_TIP must be a positive integer or none" >&2; exit 1; }
  MAX_TIP_CANON=$((10#${MAX_TIP}))
  [ "${MAX_TIP_CANON}" -gt 0 ] || { echo "error: MAX_TIP must be positive; use none to clear" >&2; exit 1; }
  MIN=$(stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- get_min_tip_amount --jar_id "${SLUG}" | tr -d '"[:space:]')
  if [ "${MIN}" != "null" ] && [ "${MIN}" -gt "${MAX_TIP_CANON}" ]; then
    echo "error: MAX_TIP=${MAX_TIP_CANON} is below the current minimum ${MIN}; no transaction sent" >&2; exit 1
  fi
  ARGS+=(--max_amount "${MAX_TIP_CANON}")
fi
stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "${ARGS[@]}"
echo "==> Maximum after:"
stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- get_max_tip_amount --jar_id "${SLUG}"
