#!/usr/bin/env bash
set -euo pipefail

# Set or clear the protocol fee recipient. Unset FEE_RECIPIENT (or `none`)
# sends fees back to the admin. Warn when the recipient lacks the default
# token trustline, because fees will then be held by the contract.
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }

invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
BEFORE=$(invoke get_fee_recipient | tr -d '"[:space:]')
ADMIN=$(invoke get_admin | tr -d '"[:space:]')
echo "==> Fee recipient before: ${BEFORE}"
RECIPIENT="${FEE_RECIPIENT:-}"
if [ -z "${RECIPIENT}" ] || [ "${RECIPIENT}" = "none" ]; then
  echo "==> Clearing fee recipient; fees will go to admin ${ADMIN}"
  invoke set_fee_recipient
else
  RECIPIENT_ADDRESS=$(stellar keys address "${RECIPIENT}" 2>/dev/null) || { echo "error: could not resolve FEE_RECIPIENT '${RECIPIENT}'" >&2; exit 1; }
  if command -v curl >/dev/null 2>&1; then
    TOKEN=$(invoke get_token | tr -d '"[:space:]')
    ASSET_LINE=$(stellar contract invoke --id "${TOKEN}" --source "${SOURCE}" --network "${NETWORK}" -- name 2>/dev/null | tr -d '"[:space:]' || true)
    if [ -n "${ASSET_LINE}" ] && [[ "${ASSET_LINE}" == *:* ]]; then
      CODE="${ASSET_LINE%%:*}"; ISSUER="${ASSET_LINE#*:}"
      case "${NETWORK}" in testnet) HORIZON_URL="${HORIZON_URL:-https://horizon-testnet.stellar.org}";; mainnet) HORIZON_URL="${HORIZON_URL:-https://horizon.stellar.org}";; *) HORIZON_URL="${HORIZON_URL:-http://localhost:8000}";; esac
      if ! curl -fsS "${HORIZON_URL}/accounts/${RECIPIENT_ADDRESS}" 2>/dev/null | jq -e --arg c "${CODE}" --arg i "${ISSUER}" '[.balances[] | select((.asset.code // .asset_code) == $c and (.asset.issuer // .asset_issuer) == $i)] | length > 0' >/dev/null; then
        echo "warning: ${RECIPIENT_ADDRESS} has no ${ASSET_LINE} trustline; fees will be held until it does" >&2
      fi
    fi
  fi
  echo "==> Setting fee recipient to ${RECIPIENT_ADDRESS}"
  invoke set_fee_recipient --recipient "${RECIPIENT_ADDRESS}"
fi
echo "==> Fee recipient after: $(invoke get_fee_recipient | tr -d '"[:space:]')"
