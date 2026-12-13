# Architecture

## Layers

1. **Sources** (`config/`): one directory per app, holding the real files.
2. **Helpers** (`config/bin/`): `create_symlink`, `copy` and `colors` are used by the setup scripts and are also installed as commands.
3. **Installers** (`setup/`): put sources and dependencies in place.

```text
install.sh (root) ──> setup/packages.sh        pacman packages

run by hand, as the normal user:
setup/symlinks.sh      ──> config/bin/create_symlink ──> $HOME, ~/.config
                       └─> config/bin/copy           ──> ~/.gitconfig
setup/binaries.sh      ──> config/bin/create_symlink ──> ~/.local/bin
setup/tmux-plugins.sh  ──> git clone                 ──> ~/.tmux/plugins
```

`install.sh` requires root. The other scripts write to `$HOME`, so running them as root would target `/root`.

## Where each source goes

`setup/symlinks.sh` is split into sections. Each can be switched with `--<name>`, `--no-<name>`, `--only a,b,c` or `--all`.

| Section | Default | Source | Destination | Type |
|---|---|---|---|---|
| `git` | off | `config/git/.gitconfig` | `~/.gitconfig` | copy |
| `hypr` | on | `config/hypr/` | `~/.config/hypr` | directory link |
| `zsh` | on | `config/zsh/zshrc` | `~/.zshrc` | file link |
| `alacritty` | on | `config/alacritty` | `~/.config/alacritty` | directory link |
| `tmux` | on | `config/tmux/tmux.conf` | `~/.tmux.conf` | file link |
| `zed` | on | `config/zed` | `~/.config/zed` | directory link |
| `wezterm` | on | `config/wezterm` | `~/.config/wezterm` | directory link |
| `opencode` | on | `commands`, `opencode.jsonc`, `cli.json`, `opencode-quota` in `config/opencode/` | same names in `~/.config/opencode/` | link per item |
| `claude-work` | on | `settings.json`, `CLAUDE.md`, `agents`, `skills/rv` in `config/claude/` | same names in `~/.claude-work/` | link per item |
| `claude-personal` | on | same as above | same names in `~/.claude-personal/` | link per item |

Not covered by `symlinks.sh`:

| Source | Destination | How |
|---|---|---|
| `config/bin/*` | `~/.local/bin/` | `setup/binaries.sh` |
| `config/waybar` | `~/.config/waybar` | linked by hand |
| `config/fonts/JBMCustom` | `~/.local/share/fonts/JBMCustom` | copied by hand |

## Helper behaviour

`create_symlink <target> <link>` and `copy <target> <link>`:

- make relative paths absolute and strip trailing slashes;
- create the parent directory;
- **delete whatever is at the destination** with `rm -rf`, without a backup.

They differ when the destination is an existing directory. `copy` always places the target inside it. `create_symlink` does so only when the target is a file; when the target is a directory, it replaces the destination.

## Cross-module dependencies

- **Hyprland and its plugin**: `hyprland.lua`, `mappings.lua` and `functions.lua` all `require` `config/hypr/plugins/split-monitor-workspaces`, a local clone of <https://github.com/zjeffer/split-monitor-workspaces>. Without it the config doesn't load.
- **Waybar and Hyprland**: `hyprland.lua` starts Waybar and exposes the plugin as the global `smw`. Waybar's workspace scrolling calls `smw.cycle_workspaces(...)` through `hyprctl dispatch`, so keep the `_G.smw` line.
- **Hyprland and Alacritty**: `window-rules.lua` sets the opacity for the `Alacritty` window class, on top of Alacritty's own `opacity`.
- **Hyprland and Spotify**: `functions.lua` and `window-rules.lua` both rely on the window class `Spotify` and the special workspace `spotify`.
- **Hyprland's `PATH`**: it only has the system directories, so commands in `~/.cargo/bin` or `~/.local/bin` need a full path in `exec_cmd`.
- **tmux and `config/bin`**: the `C-j` binding calls `session_fzf`, which must be on `PATH`.
- **tmux and TPM**: `tmux.conf` runs `~/.tmux/plugins/tpm/tpm`. `setup/tmux-plugins.sh` reads the `@plugin` lines from the linked `~/.tmux.conf`, so link tmux first.
- **zsh load order**: `zshrc` loads oh-my-zsh, then `zshrc.path`, `zshrc.alias` and `zshrc.dev`.
- **Claude aliases**: `clr` needs the `reviewer` agent. `claude-work` and `claude-personal` select a profile through `CLAUDE_CONFIG_DIR`.
- **Fonts**: WezTerm and Zed use `JBM Custom`, from `config/fonts`. Alacritty and Waybar use Nerd Fonts that this repo doesn't include.

## Known gaps

Bugs, missing install steps and improvements are tracked in [backlog.md](backlog.md).
