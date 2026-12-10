# dotfiles

Personal Arch Linux + Hyprland setup. The files in `config/` are symlinked into `$HOME`, so the repo and the live system stay in sync.

## What's inside

| Area | Configs |
|---|---|
| Desktop | Hyprland, Waybar |
| Terminal | Alacritty, WezTerm, tmux, zsh |
| Editor | Zed |
| AI agents | Claude Code, OpenCode |
| Other | Git, a custom font and small commands in `config/bin` |

## Install

> **Warning:** the symlink scripts delete whatever is at each destination, without a backup. Save your existing configs first.

Clone to `~/.dotfiles`, since some configs expect that path:

```bash
git clone https://github.com/BTbackM/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Get the Hyprland plugin, which the Hyprland config needs to load:

```bash
git clone https://github.com/zjeffer/split-monitor-workspaces config/hypr/plugins/split-monitor-workspaces
```

Run the scripts. Only the first one needs root:

```bash
sudo ./install.sh          # packages
./setup/symlinks.sh        # configs
./setup/binaries.sh        # commands, into ~/.local/bin
./setup/tmux-plugins.sh    # tmux plugins, after symlinks.sh
```

To link only some configs, use `./setup/symlinks.sh --only zsh,tmux`. `--help` lists every section. Git is off by default, because its config contains a personal identity.

The install isn't fully automated yet: most packages, oh-my-zsh, Waybar and the fonts are still set up by hand. See the [backlog](docs/backlog.md) for what's missing.

## Documentation

- [Architecture](docs/architecture.md): where each config goes and what depends on what
- [Modules](docs/modules.md): what each file does
- [Decisions](docs/decisions.md): why it's set up this way
- [Preferences](docs/preferences.md): apps, look and keybindings
- [Backlog](docs/backlog.md): known bugs and improvements

AI agents start at [AGENTS.md](AGENTS.md).
