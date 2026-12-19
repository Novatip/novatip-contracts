#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failures=0

expect_error() {
  local name="$1" expected="$2"; shift 2
  local output status
  set +e
  output=$("$@" 2>&1)
  status=$?
  set -e
  if [ "${status}" -eq 0 ] || ! grep -Fq "${expected}" <<<"${output}"; then
    printf 'FAIL: %s (status=%s, expected=%s)\n%s\n' "${name}" "${status}" "${expected}" "${output}" >&2
    failures=$((failures + 1))
  fi
}

expect_error "recurring requires NETWORK" "NETWORK is required" bash "${ROOT}/scripts/recurring.sh" show
expect_error "tip-many requires NETWORK" "NETWORK is required" bash "${ROOT}/scripts/tip-many.sh"
expect_error "transfer requires NETWORK" "NETWORK is required" bash "${ROOT}/scripts/transfer-jar.sh"
expect_error "set-min-tip requires NETWORK" "NETWORK is required" bash "${ROOT}/scripts/set-min-tip.sh"

if [ "${failures}" -ne 0 ]; then
  exit 1
fi
echo "script validation checks passed"
