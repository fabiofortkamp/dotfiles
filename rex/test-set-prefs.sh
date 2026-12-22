#!/usr/bin/env bash
# Checks that set-prefs.sh leaves Rex's preferences as expected. Writes to
# a throwaway defaults domain, so Rex's live settings are never touched.
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
export REX_DEFAULTS_DOMAIN="com.superlogical.rex.test-$$"
cleanup() {
  defaults delete "$REX_DEFAULTS_DOMAIN" >/dev/null 2>&1 || true
  rm -f "$HOME/Library/Preferences/$REX_DEFAULTS_DOMAIN.plist"
}
trap cleanup EXIT
"$dir/set-prefs.sh"

check() {
  local got
  got="$(defaults read "$REX_DEFAULTS_DOMAIN" "Workspace.$1")"
  [[ "$got" == "$2" ]] || { echo "FAIL: $1 is '$got', expected '$2'"; exit 1; }
}
check terminalFontName "VictorMono Nerd Font Mono"
check terminalFontStyle "Medium"
check terminalFontPointSize "18"
check terminalAllowsLigatures "1"
check appearance "system"
check darkThemeID "whitby-bay"
check lightThemeID "coastal-linen"
check interfaceStyle "blendTheme"
check terminalOptionKeyBehavior "rightActsAsAlt"
echo "PASS"
