#!/usr/bin/env bash
# Rex.app keeps its terminal font and themes in macOS preferences, not in
# init.lua (which cannot set them), so apply them here. The font matches
# Herdr.app's font and size, with ligatures on; the themes are the ones
# the Neovim Rex pair is matched to. Both Option keys type accents and
# special characters, as in Ghostty and Herdr.app, instead of sending Alt.
# Takes effect on Rex's next launch.
set -euo pipefail

if [[ "$(uname)" != "Darwin" ]]; then
  exit 0
fi

DOMAIN="${REX_DEFAULTS_DOMAIN:-com.superlogical.rex}"
defaults write "$DOMAIN" Workspace.terminalFontName -string "VictorMono Nerd Font Mono"
defaults write "$DOMAIN" Workspace.terminalFontStyle -string "Medium"
defaults write "$DOMAIN" Workspace.terminalFontPointSize -float 18
defaults write "$DOMAIN" Workspace.terminalAllowsLigatures -bool true
defaults write "$DOMAIN" Workspace.appearance -string "system"
defaults write "$DOMAIN" Workspace.darkThemeID -string "whitby-bay"
defaults write "$DOMAIN" Workspace.lightThemeID -string "coastal-linen"
defaults write "$DOMAIN" Workspace.interfaceStyle -string "blendTheme"
defaults write "$DOMAIN" Workspace.terminalOptionKeyBehavior -string "composesText"
