#!/usr/bin/env bash

set -e          # Exit immediately if a command exits with non-zero status
set -u          # Treat unset variables as an error
set -o pipefail # Return value of a pipeline is the status of the last command that failed

cwd=$(pwd)

if [ -d "$HOME/build/neovim" ]; then
  echo "Removing old neovim directory"
  rm -rf "$HOME/build/neovim"
fi

echo "Cloning neovim source"
git clone https://github.com/neovim/neovim.git "$HOME/build/neovim"
cd "$HOME/build/neovim"

echo "Installing neovim from $(pwd)"
# The bundled libghostty-vt is unpacked under .deps/, inside this clone, and
# its build.zig asks git for its own version. Without a ceiling, git finds
# Neovim's repo instead, and when HEAD carries Neovim's `nightly` tag
# ghostty panics ("tagged releases must be in vX.Y.Z format"). Stopping
# discovery at .deps/ makes ghostty fall back to a plain dev version.
export GIT_CEILING_DIRECTORIES="$HOME/build/neovim/.deps"

# mise exec puts mise-managed tools (zig, for the bundled libghostty-vt) on
# PATH -- neither this script nor dotbot's shell steps activate mise.
mise exec -- make CMAKE_EXTRA_FLAGS="-DCMAKE_INSTALL_PREFIX=$HOME/.local" CMAKE_BUILD_TYPE=RelWithDebInfo
mise exec -- make install

echo "Returning to $cwd"
cd $cwd
