# Wiki

## Contributing
To setup dev environment run
```bash
script/dev-setup.sh
```

Review and verify installed overcommit hooks
```bash
bundle exec overcommit --sign
```

## Fonts
Cool looking fonts
 - Meslo LGS NF (comes with Powerlevel10k)
 - FiraCode Nerd Font Mono

On Ubuntu I had to manually download and install the fonts. See if it can be automated

## Customizations
Configuration setup is controlled via custom env variables. Custom variables are prefixed with `V_`.

### V_HOST
Used to load host specific NeoVim plugin directory.

### V_THEME
Used to load Tmux theme and NeoVim colorscheme. Supported options are
- `tokyo-night-day`
- `tokyo-night-storm`
- `catppuccin-mocha`
- `catppuccin-latte`

To change the theme
- update the V_THEME in shell rc files
- restart tmux (exit all tmux sessions and `tmux kill-server`)
- change the color preset in the `iTerm2 > Settings > Profile > Colors > Color presets`
- restart iTerm2

## Login-shell environment
Environment (PATH, exports) lives in drop-in directories, sourced by `~/.zprofile` (login shells, so the env also reaches non-interactive tools):
```
~/.zsh/profile.d/*.zsh          # all OSes
~/.zsh/darwin.profile.d/*.zsh   # macOS
~/.zsh/linux.profile.d/*.zsh    # Linux
```
The OS directory is picked by `uname -s` (lowercased). Missing directories are skipped.

Any tag can contribute a snippet; rcm merges the directory across tags, so each tool keeps its config in its own tag:

To add one, create `tag-<name>/zsh/profile.d/<name>.zsh` (or `zsh/<os>.profile.d/`) and run `rcup`. Files load in alphabetical order; use a numeric prefix when order matters. Host specific config still goes in `host-*/zshrc.local`.

### Per-tool interactive config
Aliases, functions and completions go in `~/.zsh/rc.d/*.zsh` (all OSes) or `~/.zsh/<os>.rc.d/*.zsh` (one OS), sourced from `~/.zshrc` after oh-my-zsh and right before `~/.zshrc.local`, so hosts can override. These can't live in the `profile.d` dirs: those load from `~/.zprofile`, which non-login shells (e.g. GNOME Terminal on Ubuntu) never read.

| Directory | Loaded from | For |
|---|---|---|
| `~/.zsh/profile.d/` | `~/.zprofile` | Environment (PATH, exports), all OSes |
| `~/.zsh/<os>.profile.d/` | `~/.zprofile` | Environment (PATH, exports), one OS |
| `~/.zsh/rc.d/` | `~/.zshrc` | Per-tool interactive setup, all OSes |
| `~/.zsh/<os>.rc.d/` | `~/.zshrc` | Per-tool interactive setup, one OS |

Anything that has to run *before* oh-my-zsh (e.g. the powerlevel10k theme) can't use these dirs and stays inline in `zshrc` behind an `$OSTYPE` check.

## Ideas
  - Josh Medeski [dotfiles](https://github.com/joshmedeski/dotfiles)
    - OSX [options](https://github.com/joshmedeski/dotfiles/blob/main/install/osx.sh) looks very interesting
    - [gitlinker](https://github.com/joshmedeski/dotfiles/blob/main/.config/nvim/lua/plugins/gitlinker.lua)

## Tricks
  - Run neovim in [Docker](https://github.com/LazyVim/LazyVim?tab=readme-ov-file#-getting-started)

## Brew
Common brew operations

### Check reverse dependency
Check with packages depend on a particular package.
```bash
brew uses --recursive --installed <package>
```

### Dry run brew dump
Print brew dump to standard output to cross reference with ~/.Brewfile
```bash
brew bundle dump --file=-
```

## LSP servers
Procedures for installing LSP servers.

### Pyright
Installed via [npm](https://github.com/microsoft/pyright/blob/7f60dc7fcfb6e569a05593b4407dd073228cc782/docs/installation.md#npm-package). This means that project must specify node version (currently managed via fnm) and pyright npm package must be globally installed.

### Additional software for manual installation
- [sdkman](https://sdkman.io/)
- [fnm](https://github.com/schniz/fnm#installation)
