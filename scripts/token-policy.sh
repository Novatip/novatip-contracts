#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/lib/env.sh"
. "${NOVATIP_ROOT}/scripts/lib/cli.sh"
require_env NETWORK SOURCE SLUG DEFAULT_ONLY
require_contract_id
require_stellar_cli
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }
case "${DEFAULT_ONLY}" in true|false|status) ;; *) echo "error: DEFAULT_ONLY must be true, false, or status" >&2; exit 1;; esac
invoke() { stellar contract invoke --id "${CONTRACT_ID}" --source "${SOURCE}" --network "${NETWORK}" -- "$@"; }
show() {
  echo "    default-token-only: $(invoke get_jar_tokens_default_only --jar_id "${SLUG}")"
  echo "    allowed tokens:"
  invoke get_allowed_tokens --jar_id "${SLUG}" | jq -r '.[]? // .' | sed 's/^/      /'
}
echo "==> Token policy before for ${SLUG}"; show
if [ "${DEFAULT_ONLY}" != "status" ]; then
  invoke set_jar_tokens_default_only --jar_id "${SLUG}" --default_only "${DEFAULT_ONLY}"
  echo "==> Token policy after for ${SLUG}"; show
else
  echo "==> Status only; no transaction sent"
fi
