# Changelog

## [Unreleased]

### Installation
- Fixed the Neovim source build, which now needs Zig 0.17.x for its bundled
  libghostty-vt: Zig is pinned in `mise-config.toml`, `mise install` runs before
  `build_neovim.sh`, and the build runs under `mise exec`.
- `build_neovim.sh` sets `GIT_CEILING_DIRECTORIES` to the clone's `.deps/`, so
  libghostty-vt's version check can't see Neovim's `nightly` tag and panic.

### Herdr desktop app
- Added the `herdr-app` cask and an install step for its `herdr-core` service
  (no Homebrew formula; official installer into `~/.local/bin`, skipped if present).
- Added `herdr-app/`, linked into `~/.config/herdr-app/` file by file, starting
  with the app's default `settings.json` and `keys.json`.
- Matched the app to Ghostty: a Catppuccin Frappé theme generated from Ghostty's
  palette (mauve accent), VictorMono Nerd Font Mono at 18, and the TUI's
  `~/.herdr/worktrees` directory.
- Ported the TUI's `ctrl+a` prefix bindings to the app as Cmd+Ctrl chords with the
  same letters (the app has no prefix mode), on top of its default Cmd shortcuts.
- Added the Traveler gallery layout (RPG map, town sidebar, party cards) as a
  submodule pinned to reviewed commit `c238029`, initialised by `install`.
- Opted out of Pixel HQ's music-box telemetry (`musicboxTelemetry: false`); Pixel HQ
  itself is installed by hand on this Mac only, not tracked here. Its music box
  writes `ctrl-shift-m` into `keys.json` on every load, so that binding is kept.

### Rex terminal
- `./install` applies Rex's theme preferences (`whitby-bay` dark,
  `silver-point-light` light, following the system, `blendTheme` interface
  style) next to its font. `rex/set-font.sh` is now `rex/set-prefs.sh`, and
  its test writes to a throwaway defaults domain instead of Rex's own.

### Editor (Neovim)
- Inside Rex, Neovim uses a light/dark colorscheme pair (a placeholder for
  now) that follows the background Rex reports, live when Rex sends theme
  notifications; elsewhere it stays on Catppuccin Frappe.
  `NVIM_REX_PAIR=dark,light` overrides the pair for one session (temporary).

## [1.0.0] - 2026-09-22

### Installation
- Migrated the entire dotfiles installation from GNU Stow to
  [dotbot](https://github.com/anishathalye/dotbot) plus the
  [dotbot-brew](https://github.com/d12frosted/dotbot-brew) plugin, both vendored as
  git submodules.
- Homebrew packages are now declared in a single `Brewfile` and installed via
  `brew bundle`.
- Added Linux bootstrap support, including a no-sudo path (manual Homebrew prefix,
  fish-without-chsh fallback) and a Lima VM target.
- Fixed several bootstrap bugs found by testing on a fresh Lima VM: `PATH` not
  picking up Homebrew's bin directories during non-interactive install steps, the
  removed `git-flow-avh` Homebrew formula (replaced with `git-flow-next`), and
  stale/incompatible native `mise` builds.

### Dev tool management (mise)
- Pruned `mise-config.toml` to the languages actually in active use (lua, node,
  python, uv), dropping Julia, Go, Rust, Ruby, Clojure, Erlang, Gleam, OPAM, ghcup.
- Removed the Julia language-server bootstrap step entirely — it was unreliable,
  and reliably OOM-killed on resource-constrained VMs — along with its supporting
  `julia/` config directory.
- Fixed a `mise-config.toml` TOML syntax bug (tool version must be a string, not an
  array) and missing Homebrew header paths that broke native builds like
  `lua`/`readline`.

### Editor (Neovim)
- Consolidated on a single, actively maintained LazyVim-based Neovim configuration,
  retiring earlier Doom Emacs / Spacemacs / prototype "nvim-advent" experiments.
- Added and refined LSP, completion (blink.cmp + Copilot), and picker (Snacks)
  support across Python, C++/CMake, Ruby/Rails, and Astro/HTML/CSS/JS.
- Standardized Tokyo Night Moon theming across Neovim, tmux, Ghostty, and lazygit.

### Shell & terminal
- Handed Fish plugin management off to fisher (plugin files no longer committed
  directly).
- Added jj (Jujutsu) support, herdr agent-navigation keybindings, and consistent
  tmux/Ghostty/Karabiner configuration.

### Housekeeping
- Removed unused AeroSpace and prototype Ghostty theme-switching configs.
- Flattened single-file config directories to the repo's top level.
