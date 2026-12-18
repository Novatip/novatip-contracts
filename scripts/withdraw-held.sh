#!/usr/bin/env bash
set -euo pipefail

# Print and withdraw a recipient's escrowed share from a past tip (#171).
#
# A recipient without a USDC trustline does not make a tip fail: the contract
# holds their share until they can receive it. This script reads that amount,
# checks the recipient's trustline with the same logic as
# `scripts/trustline.sh --check`, and withdraws the held funds.
#
# Required env (see .env.example):
#   NETWORK      testnet | mainnet | local
#   SOURCE       Stellar CLI identity used to sign (must be the recipient)
#   RECIPIENT    G... address owed the held funds
#   TOKEN        token contract id (C...); defaults to get_token
#   USDC_TOKEN   legacy alias for TOKEN
#   TO           optional destination for withdraw_held_to (default token only)
#   CONTRACT_ID  optional; defaults to .contract-id.<NETWORK>
#   HORIZON_URL  optional; overrides the Horizon endpoint for the trustline check
#
# Usage:  set -a; source .env; set +a; ./scripts/withdraw-held.sh
#         RECIPIENT=GXXXX... ./scripts/withdraw-held.sh

. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"

require_env NETWORK SOURCE RECIPIENT
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }

if [[ ! "${RECIPIENT}" =~ ^G[A-Z2-7]{55}$ ]]; then
  echo "error: RECIPIENT must be a valid Stellar G... account address (got '${RECIPIENT}')" >&2
  exit 1
fi

invoke() {
  stellar contract invoke \
    --id "${CONTRACT_ID}" \
    --source "${SOURCE}" \
    --network "${NETWORK}" \
    -- "$@"
}

DEFAULT_TOKEN="$(invoke get_token | tr -d '"[:space:]')"
TOKEN="${TOKEN:-${USDC_TOKEN:-}}"

held_for() {
  local token="$1" amount
  amount="$(invoke get_held --recipient "${RECIPIENT}" --token "${token}" | tr -d '[:space:]_ ,"')"
  [[ "${amount}" =~ ^[0-9]+$ ]] || { echo "error: unexpected held amount '${amount}' for ${token}" >&2; return 1; }
  amount="${amount#${amount%%[!0]*}}"; [ -n "${amount}" ] || amount=0
  printf '%s' "${amount}"
}

if [ -z "${TOKEN}" ]; then
  echo "==> Held balances for ${RECIPIENT}"
  TOKENS="$(invoke get_allowed_tokens | jq -r '.[]? // .')"
  FOUND=0
  while IFS= read -r token; do
    [ -n "${token}" ] || continue
    amount="$(held_for "${token}")"
    if [ "${amount}" != "0" ]; then echo "    ${token}: ${amount} smallest units"; FOUND=1; fi
  done <<<"${TOKENS}"
  [ "${FOUND}" -eq 1 ] || echo "    no non-zero held balances"
  exit 0
fi
TOKEN="${TOKEN:-${DEFAULT_TOKEN}}"

if [ -n "${TO:-}" ] && [ "${TOKEN}" != "${DEFAULT_TOKEN}" ]; then
  echo "error: TO uses withdraw_held_to and only supports the contract's default token" >&2
  exit 1
fi

# The CLI may quote the i128 or print separators; compare canonical digits so a
# formatted "0" still counts as nothing held.
canonical_amount() {
  local amount
  amount="$(printf '%s' "$1" | tr -d '[:space:]_,"')"
  if [[ ! "${amount}" =~ ^[0-9]+$ ]]; then
    echo "error: unexpected held amount '${1}' from get_held" >&2
    return 1
  fi
  amount="${amount#"${amount%%[!0]*}"}"
  [ -n "${amount}" ] || amount="0"
  printf '%s' "${amount}"
}

echo "==> Reading held balance for ${RECIPIENT}"
HELD="$(canonical_amount "$(invoke get_held --recipient "${RECIPIENT}" --token "${TOKEN}")")"
echo "    held: ${HELD} smallest units"
if [ "${HELD}" = "0" ]; then
  echo "==> Done. Nothing is held for ${RECIPIENT}; no transaction sent."
  exit 0
fi

if [ -n "${TO:-}" ]; then
  echo "==> Withdrawing ${HELD} smallest units from ${RECIPIENT} to ${TO}"
  invoke withdraw_held_to --recipient "${RECIPIENT}" --to "${TO}"
else
  echo "==> Withdrawing ${HELD} smallest units to ${RECIPIENT}"
  invoke withdraw_held --recipient "${RECIPIENT}" --token "${TOKEN}"
fi

echo "==> Reading back the held balance"
HELD_AFTER="$(canonical_amount "$(invoke get_held --recipient "${RECIPIENT}" --token "${TOKEN}")")"
echo "    held after withdrawal: ${HELD_AFTER}"
if [ "${HELD_AFTER}" != "0" ]; then
  echo "error: get_held still reports ${HELD_AFTER} after withdraw_held" >&2
  exit 1
fi

echo "==> Done. ${HELD} smallest units were released to ${RECIPIENT}."
