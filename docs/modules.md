# Modules

What each file does. For destinations and dependencies, see [architecture.md](architecture.md).

## Desktop

### `config/hypr/` (Hyprland, Lua config)

| File | Purpose |
|---|---|
| `hyprland.lua` | Entry point: sets the Lua path, starts the workspace plugin, autostarts Waybar, hyprpaper and hyprsunset, then loads the files below |
| `monitors.lua` | Output mode, position and scale |
| `settings.lua` | Gaps, layout, input and decoration |
| `window-rules.lua` | Per-window rules |
| `mappings.lua` | All keybindings, plus the default terminal, browser and menu |
| `functions.lua` | Swaps window contents between workspaces or monitors |
| `workspace_config.lua` | Workspaces per monitor and monitor priority |
| `hyprpaper.conf` | Wallpaper |
| `.luarc.json` | Points the Lua language server at Hyprland's stubs |
| `plugins/` | Third-party clone, ignored by git |

To add a monitor, update both `monitors.lua` and `workspace_config.lua`.

### `config/waybar/` (status bar)

- `config.jsonc`: modules and formats. The `disk#d` module expects a mount at `/mnt/d`.
- `style.css`: styling.

## Terminal

### `config/alacritty/` (main terminal)

- `alacritty.toml`: window, cursor and scrolling. Imports the other two files.
- `colors.toml`: palette.
- `fonts.toml`: font family, size and offsets.

### `config/wezterm/`

- `wezterm.lua`: font, appearance and window.
- `keymaps.lua`: keybindings, returned as a table.

### `config/tmux/tmux.conf`

Prefix, bindings, two-line status bar and plugins (TPM and tmux-resurrect). To add a plugin, add a `set -g @plugin 'user/repo'` line, then run `setup/tmux-plugins.sh` or press `prefix + I`.

### `config/zsh/`

| File | Purpose |
|---|---|
| `zshrc` | Entry point: oh-my-zsh, theme, plugins, editor and fzf |
| `zshrc.path` | `PATH` entries and Android SDK variables |
| `zshrc.alias` | Aliases by tool, and the `frun` Flutter helper |
| `zshrc.dev` | Language tooling: SDKMAN (init pending), NVM and Angular CLI completion |

## Editor

### `config/zed/`

- `settings.json`: panels, fonts, theme and Vim mode.
- `keymap.json`: Vim-style bindings on top of the JetBrains base keymap.
- `themes/gruvbox.json`: despite its name, defines the custom "BT Light Soft" theme.

## AI agents

### `config/claude/` (Claude Code, shared by both profiles)

| File | Purpose |
|---|---|
| `CLAUDE.md` | Global instructions for every project |
| `settings.json` | Permissions, models, effort, status line and plugins |
| `agents/reviewer.md` | Read-only code reviewer |
| `skills/rv/SKILL.md` | `/rv`, which runs the reviewer on a target |

A new top-level item or skill needs an entry in `link_claude` in `setup/symlinks.sh`. New files in `agents/` are picked up automatically.

### `config/opencode/`

| File | Purpose |
|---|---|
| `opencode.jsonc` | Main config: engram MCP server, plugins and providers |
| `cli.json` | Terminal UI theme |
| `opencode-quota/settings.jsonc` | Settings for the plan usage plugin |
| `commands/commit.md` | `/commit`, which groups changes into commits |

New files in `commands/` are picked up automatically.

## Commands: `config/bin/`

| Command | Purpose |
|---|---|
| `create_symlink` | Replaces the destination with a symlink; used by the setup scripts |
| `copy` | Replaces the destination with a copy; used for the Git config |
| `colors` | Colour variables, meant to be sourced |
| `adb-qr` | Pairs an Android phone for wireless debugging by QR code |
| `session_fzf` | Switches tmux session with fzf |
| `spotify_tmux` | Opens `spotify_player` in a tmux popup |
| `create_release` | Unfinished |

Run `setup/binaries.sh` after adding a command so it gets linked.

## Setup: `setup/`

| Script | Purpose |
|---|---|
| `packages.sh` | Installs pacman packages |
| `symlinks.sh` | Links or copies the configs, by section |
| `binaries.sh` | Links everything in `config/bin` into `~/.local/bin` |
| `tmux-plugins.sh` | Clones TPM and the plugins listed in `~/.tmux.conf` |

To add an app, create `config/<app>/`, add `<app>:1` to `sections` in `symlinks.sh`, and add its `if` block at the end.

## Other

- `config/git/.gitconfig`: Git identity and `pull.rebase`.
- `config/fonts/JBMCustom/`: the custom "JBM Custom" font, in four styles.
- `Dockerfile`, `docker-compose.yml`: Arch container with a sudo user and the repo mounted at `/home/archlinux/dotfiles`.
