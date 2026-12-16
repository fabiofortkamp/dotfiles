#!/usr/bin/env bash
# Checks that set-font.sh leaves Rex's preferences as expected.
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
"$dir/set-font.sh"

check() {
  local got
  got="$(defaults read com.superlogical.rex "Workspace.$1")"
  [[ "$got" == "$2" ]] || { echo "FAIL: $1 is '$got', expected '$2'"; exit 1; }
}
check terminalFontName "VictorMono Nerd Font Mono"
check terminalFontStyle "Medium"
check terminalFontPointSize "18"
check terminalAllowsLigatures "1"
echo "PASS"
