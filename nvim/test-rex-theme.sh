#!/usr/bin/env bash
# Checks that Neovim picks its colorscheme from Rex's background.
# Boots this repo's config headless (not the live ~/.config/nvim).
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
config_home="$(mktemp -d)"
trap 'rm -rf "$config_home"' EXIT
ln -s "$dir" "$config_home/nvim"

# probe TERM_PROGRAM BACKGROUND EXPR [CMD]: value of the Lua EXPR after
# startup with 'background' preset (empty: left to Neovim) and CMD run.
# CMD runs on VimEnter, since Neovim fires no OptionSet before it, the way
# a theme change Rex reports arrives after startup.
probe() {
  local args=()
  [[ -n "$2" ]] && args+=(--cmd "set background=$2")
  env -u TERM_PROGRAM ${1:+TERM_PROGRAM="$1"} XDG_CONFIG_HOME="$config_home" \
    nvim --headless "${args[@]}" \
    -c "autocmd VimEnter * ++nested ${4:+$4 |} lua io.stdout:write(tostring($3))" \
    -c 'autocmd VimEnter * qa!' 2>/dev/null
}

check() {
  local got
  got="$(probe "$2" "$3" "$4" "${5:-}")"
  [[ "$got" == "$6" ]] || { echo "FAIL: $1 is '$got', expected '$6'"; exit 1; }
}
scheme=vim.g.colors_name
# Neovim's own guard: background detection stops once a script, rather than
# Neovim's Lua (negative script ID), sets 'background'.
unpinned="(function(i) return not i.was_set or i.last_set_sid < 0 end)(vim.api.nvim_get_option_info2('background'))"
check "outside Rex" "" dark "$scheme" "" catppuccin-frappe
check "outside Rex, light" "" light "$scheme" "" catppuccin-frappe
# Rose Pine names every variant "rose-pine", so the pair's halves are told
# apart by Normal's background.
normal_bg="string.format('#%06x', vim.api.nvim_get_hl(0, { name = 'Normal' }).bg)"
moon_bg="#232136"
dawn_bg="#faf4ed"
check "Rex, dark" rex dark "$normal_bg" "" "$moon_bg"
check "Rex, light" rex light "$normal_bg" "" "$dawn_bg"
check "Rex, flipped to light" rex dark "$normal_bg" "set background=light" "$dawn_bg"
check "Rex, flipped to dark" rex light "$normal_bg" "set background=dark" "$moon_bg"
check "Rex, background left to Neovim" rex "" "$unpinned" "" true
NVIM_REX_PAIR="tokyonight-night,tokyonight-day" \
  check "Rex, NVIM_REX_PAIR, dark" rex dark "$scheme" "" tokyonight-night
echo "PASS"
