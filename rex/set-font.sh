#!/usr/bin/env bash
# Rex.app keeps its terminal font in macOS preferences, not in init.lua
# (which cannot set fonts yet), so apply it here. Matches Herdr.app's
# font and size, with ligatures on. Takes effect on Rex's next launch.
set -euo pipefail

if [[ "$(uname)" != "Darwin" ]]; then
  exit 0
fi

DOMAIN="com.superlogical.rex"
defaults write "$DOMAIN" Workspace.terminalFontName -string "VictorMono Nerd Font Mono"
defaults write "$DOMAIN" Workspace.terminalFontStyle -string "Medium"
defaults write "$DOMAIN" Workspace.terminalFontPointSize -float 18
defaults write "$DOMAIN" Workspace.terminalAllowsLigatures -bool true
