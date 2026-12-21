#!/usr/bin/env bash
set -euo pipefail

# Verify the topic pages are present before checking contractspec doc comments.
for doc in docs/README.md docs/functions.md docs/errors.md docs/events.md docs/escrow.md docs/recurring.md docs/admin.md docs/design/jar-discovery.md; do
  [ -s "$doc" ] || { echo "error: missing or empty $doc" >&2; exit 1; }
done

# Soroban embeds each Rust doc comment in contractspecv0 and truncates
# individual docs at 1024 bytes.
LC_ALL=C awk '
  function check() {
    if (length(block) > 1024) {
      printf "error: documentation block exceeds 1024 bytes: %d\n", length(block) > "/dev/stderr"
      failed = 1
    }
    block = ""
  }
  /^\/\/\// { block = block $0 "\n"; next }
  { if (block != "") check() }
  END { if (block != "") check(); exit failed }
' contracts/tip-splitter/src/lib.rs
