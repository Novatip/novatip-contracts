#!/usr/bin/env bash
set -euo pipefail

# Admin recovery for a jar whose owner key is lost. Prints the complete state,
# requires the exact slug, and blocks mainnet unless explicitly overridden.
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE SLUG NEW_OWNER
require_contract_id
require_stellar_cli
if [ "${NETWORK}" = "mainnet" ] && [ "${CONFIRM_MAINNET:-}" != "1" ]; then
  echo "error: recoveries on mainnet require CONFIRM_MAINNET=1" >&2; exit 1
fi
invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
NEW_OWNER_ADDRESS=$(stellar keys address "${NEW_OWNER}" 2>/dev/null || printf '%s' "${NEW_OWNER}")
echo "==> Jar ${SLUG} before recovery"
invoke get_jar --jar_id "${SLUG}"
invoke get_jar_stats --jar_id "${SLUG}"
if [ "${YES:-}" != "1" ]; then
  printf "Type the slug '%s' to confirm recovery: " "${SLUG}"; read -r confirmation
  [ "${confirmation}" = "${SLUG}" ] || { echo "error: confirmation did not match; no transaction sent" >&2; exit 1; }
fi
echo "==> Recovering ${SLUG} to ${NEW_OWNER_ADDRESS}"
invoke admin_recover_jar --jar_id "${SLUG}" --new_owner "${NEW_OWNER_ADDRESS}"
echo "==> Recovery event (recent history)"
EVENT=jar_recov SLUG="${SLUG}" NETWORK="${NETWORK}" CONTRACT_ID="${CONTRACT_ID}" "${NOVATIP_ROOT}/scripts/events.sh" || true
echo "==> Jar ${SLUG} after recovery"
invoke get_jar --jar_id "${SLUG}"
invoke get_jar_stats --jar_id "${SLUG}"
