#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE
require_contract_id
require_stellar_cli
invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
echo "==> Running migrate on ${CONTRACT_ID}"
OUTPUT=$(invoke migrate 2>&1) || { echo "error: migrate failed:" >&2; echo "${OUTPUT}" >&2; exit 1; }
printf '%s\n' "${OUTPUT}"
echo "==> Migration event (recent history)"
EVENT=migrate NETWORK="${NETWORK}" CONTRACT_ID="${CONTRACT_ID}" "${NOVATIP_ROOT}/scripts/events.sh" || true
echo "==> Schema version check"
if invoke get_schema_version >/dev/null 2>&1; then invoke get_schema_version; else echo "    get_schema_version is not exposed; migrate completed without a view"; fi
