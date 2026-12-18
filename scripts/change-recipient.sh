#!/usr/bin/env bash
set -euo pipefail

# Replace one recipient in a jar while retaining that recipient's share and
# position. SOURCE must control the old recipient; no transaction is signed
# until every local validation below has passed.
# Required: NETWORK, SOURCE, SLUG, NEW_RECIPIENT

. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"

require_env NETWORK SOURCE SLUG NEW_RECIPIENT
require_contract_id
require_stellar_cli

if [[ ! "${SLUG}" =~ ^@[a-z0-9_-]{3,32}$ ]]; then
  echo "error: SLUG must be a canonical @-prefixed slug (3–32 lowercase letters, digits, '_' or '-')" >&2
  exit 1
fi
if ! SOURCE_ADDRESS=$(stellar keys address "${SOURCE}"); then
  echo "error: could not resolve SOURCE identity '${SOURCE}'" >&2
  exit 1
fi
if ! NEW_ADDRESS=$(stellar keys address "${NEW_RECIPIENT}" 2>/dev/null); then
  echo "error: could not resolve NEW_RECIPIENT identity '${NEW_RECIPIENT}'" >&2
  exit 1
fi

invoke() {
  stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" \
    --network "${NETWORK}" -- "$@"
}

if ! BEFORE=$(invoke get_jar --jar_id "${SLUG}" 2>&1); then
  echo "error: jar ${SLUG} does not exist or could not be read; no transaction sent" >&2
  echo "${BEFORE}" >&2
  exit 1
fi
if ! jq -e --arg old "${SOURCE_ADDRESS}" '.splits | any(.[]; .to == $old)' <<<"${BEFORE}" >/dev/null; then
  echo "error: SOURCE ${SOURCE_ADDRESS} is not a recipient of ${SLUG}; no transaction sent" >&2
  exit 1
fi
if jq -e --arg new "${NEW_ADDRESS}" '.splits | any(.[]; .to == $new)' <<<"${BEFORE}" >/dev/null; then
  echo "error: NEW_RECIPIENT ${NEW_ADDRESS} is already a recipient of ${SLUG}; no transaction sent" >&2
  exit 1
fi

echo "==> Splits before changing ${SLUG}"
jq -r '.splits[] | "    \(.to)  \(.bps) bps"' <<<"${BEFORE}"
echo "==> Changing ${SOURCE_ADDRESS} to ${NEW_ADDRESS}"
invoke change_recipient --jar_id "${SLUG}" --old "${SOURCE_ADDRESS}" --new "${NEW_ADDRESS}"

if ! AFTER=$(invoke get_jar --jar_id "${SLUG}" 2>&1); then
  echo "error: change completed but the updated jar could not be read" >&2
  echo "${AFTER}" >&2
  exit 1
fi
echo "==> Splits after changing ${SLUG}"
jq -r '.splits[] | "    \(.to)  \(.bps) bps"' <<<"${AFTER}"
