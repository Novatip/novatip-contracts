#!/usr/bin/env bash
set -euo pipefail

status=0
while IFS= read -r line; do
  action=$(printf '%s\n' "$line" | sed -nE 's/.*uses:[[:space:]]*([^[:space:]#]+).*/\1/p')
  [ -z "$action" ] && continue
  if ! printf '%s\n' "$action" | grep -qE '@[0-9a-fA-F]{40}$' || ! printf '%s\n' "$line" | grep -qE '#[[:space:]]*v[0-9]'; then
    echo "unpinned GitHub Action: $line" >&2
    status=1
  fi
done < <(grep -RhsE '^[[:space:]]*(-[[:space:]]*)?uses:' .github/workflows 2>/dev/null || true)
exit "$status"
