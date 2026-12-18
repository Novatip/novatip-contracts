#!/usr/bin/env bash
set -euo pipefail

# Verify that events.sh knows every event topic published by the contract.
. "$(dirname "${BASH_SOURCE[0]}")/lib/events.sh"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="${ROOT}/contracts/tip-splitter/src/lib.rs"
mapfile -t PUBLISHED < <(grep -oE 'symbol_short!\("[a-z_]+' "${SOURCE}" \
  | sed 's/.*"//' | sort -u | grep -vE '^(decimals|on_tip)$' || true)

fail=0
for topic in "${PUBLISHED[@]}"; do
  [[ " ${VALID_EVENTS[*]} " == *" ${topic} "* ]] || {
    echo "FAIL: contract publishes '${topic}', but events.sh does not decode it"
    fail=1
  }
done
for topic in "${VALID_EVENTS[@]}"; do
  printf '%s\n' "${PUBLISHED[@]}" | grep -qx "${topic}" || {
    echo "FAIL: events.sh lists '${topic}', but the contract does not publish it"
    fail=1
  }
done
[ "${fail}" -eq 0 ] && echo "check-events: OK — ${#PUBLISHED[@]} topics covered" || exit 1
