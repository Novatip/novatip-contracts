#!/usr/bin/env bash

# Add the contract error name and meaning to a raw Stellar CLI failure.
contract_error_hint() {
  local message="${1:-}" code name meaning
  code=$(printf '%s' "$message" | sed -nE 's/.*Error\(Contract, *#([0-9]+)\).*/\1/p' | head -n1)
  local map="${NOVATIP_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}/scripts/lib/error-map.json"
  if [ -z "$code" ] || [ ! -f "$map" ]; then
    printf '%s\n' "$message"
    return
  fi
  name=$(jq -r --arg code "$code" '.[$code].name // empty' "$map")
  meaning=$(jq -r --arg code "$code" '.[$code].meaning // empty' "$map")
  printf '%s\n' "$message"
  [ -n "$name" ] && printf 'contract error #%s: %s — %s\n' "$code" "$name" "$meaning"
}
