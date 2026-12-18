#!/usr/bin/env bash
set -euo pipefail

# Keep the rustdoc contract for every public entry point enforceable in CI.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
awk '
  /^    \/\/\// { documented = 1; next }
  /^    pub fn / {
    if (!documented) { print FNR ": missing rustdoc: " $0; missing = 1 }
    documented = 0
    next
  }
  /^[[:space:]]*$/ { next }
  { documented = 0 }
  END { exit missing }
' "$ROOT/contracts/tip-splitter/src/lib.rs"
