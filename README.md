# dotfiles

macOS-based configuration for an engineering research workflow focused on the command line.

This is what suits me. Please notice that, in particular, [git](./git/) and [GitHub CLI client](./gh/)
have my username, so you should change those settings.

See [CHANGELOG.md](./CHANGELOG.md) for release history.


## Installation

### Pre-requisites
- git
- bash
- curl
- make

### Running the installation script

Installation is managed by [dotbot](https://github.com/anishathalye/dotbot), vendored as a git
submodule along with the [dotbot-brew](https://github.com/d12frosted/dotbot-brew) plugin.

Run the following commands in a shell:
```shell

git clone --recursive https://github.com/fabiofortkamp/dotfiles ~/dotfiles
cd ~/dotfiles
./install
```

## Features

### Fish as the default shell 🐟

[Fish](https://fishshell.com/) is set as the default shell, with [replacements](./fish/config.fish)
for git and [eza](https://github.com/eza-community/eza). [Fzf](https://github.com/junegunn/fzf), [atuin](https://docs.atuin.sh/) (in offline mode) and [zoxide](https://github.com/ajeetdsouza/zoxide) are also initialized.

The prompt is managed by the [starship](https://starship.rs/guide/) [configuration](./starship.toml).

Some features of the shell:

- `git` and `gh` clients fully configured;
- Helpful `TAB ⇥` completion for many commands; e.g. run `gh <TAB>` to see available
subcommands and their descriptions;
- In the shell, press `<CTRL-R>` to fuzzy search history; while in the search window, press
`<CTRL-R>` again to alternate between search scopes (all commands typed in this git workspace, directory, shell session, or the host);
- Change directories with the `z` command, which remembers your navigation history; for instance, you should be able to `z dotfiles` from any location and jump into this dotfiles 
directory;
- When searching for a file to use as an argument for something, run `CTRL-T` to use `fzf` fuzzy finder; press enter to paste the full path back into the shell;
- The shell prompt shows the current working directory, git information, and versions of the tools used by the current project;
- For quick listing directories in a pretty manner, try just the `l` abbreviation, or an enhanced `tree` shortcut.

### Neovim as default editor 📝

[Neovim](https://neovim.io/) is the default editor, and uses a [configuration](/nvim/) based on [LazyVim](https://www.lazyvim.org/).

The configuration is mainly centered around working with Python, Matlab, and Markdown files.
LSP and tree-sitter parsers are fully configured for these languages.

### Package management with homebrew 🍻

[Homebrew](https://brew.sh/) is the default tool to install new packages, installed via the
[dotbot-brew](https://github.com/d12frosted/dotbot-brew) plugin. See the [Brewfile](./Brewfile)
for a list of packages that are installed.

### Dev tool management with mise 🥙

[Mise](https://mise.jdx.dev/) is used to install and use development tools.
See the [configuration](./mise-config.toml).

My heuristic is that, if something is a programming language that I use to do my work, then
it is managed by mise and not by homebrew. The tools that I use (or at least is trying to learn how to use)
are listed in the configuration file linked above.

### Rex terminal 🦖

[Rex](https://www.superlogical.com/rex) is installed on every Mac. `./install` runs
`rex/set-prefs.sh` to set its terminal font and themes, which Rex keeps in macOS
preferences rather than in `rex/init.lua`; Rex applies them on its next launch.

Rex.app runs its own server; the Mac Mini's server is shared over its own Tailscale node,
so the MacBook Pro, iPhone and iPad can attach to the same sessions. With Rex.app running
on the Mini, run once:

```shell
set -l mini "unix://$HOME/Library/Application%20Support/rex/server.sock"
rex -S $mini server tailscale login   # sign the Rex node into the tailnet
rex -S $mini server tailscale on      # serve the API over the tailnet
rex -S $mini server tailscale pair    # show a QR code; scan it from the iPhone/iPad
```

Then add the Mini as a server in Rex on the MacBook Pro.

Inside Rex, Neovim uses a light/dark pair of colorschemes (set in
`nvim/lua/config/rex_theme.lua`) and follows the background Rex reports at startup, and
live too if Rex sends theme-change notifications; elsewhere it stays on Catppuccin Frappe.
Test with `nvim/test-rex-theme.sh`.
