#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="${ROOT}/contracts/tip-splitter/src/lib.rs"
OUTPUT="${ROOT}/scripts/lib/error-map.json"
command -v jq >/dev/null 2>&1 || { echo "error: jq is required" >&2; exit 1; }

awk '
  /pub enum Error[[:space:]]*{/ { inside=1; next }
  inside && /^}/ { exit }
  inside && match($0, /^[[:space:]]*([A-Za-z0-9_]+)[[:space:]]*=[[:space:]]*([0-9]+)/, m) { print m[2] "\t" m[1] }
' "${SOURCE}" | jq -Rn '[inputs | split("\t") | {code: .[0], name: .[1]}] | map({(.code): {name: .name, meaning: ("Contract returned " + (.name | gsub("_"; " ") | ascii_downcase))}}) | add' > "${OUTPUT}"
echo "wrote ${OUTPUT}"
