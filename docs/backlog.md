# Backlog

Known bugs and possible improvements. Delete an item once it's solved. Suggested fixes are untested unless noted.

## Bugs

- [ ] **`session_fzf` shows the current session**
  - Where: `config/bin/session_fzf:5`
  - Problem: the `grep` pattern contains literal quotes, so it never matches and nothing is filtered out.
  - Fix: `grep -vxF "$(tmux display-message -p '#S')"`

- [ ] **`spotify_tmux` never detects the Spotify session**
  - Where: `config/bin/spotify_tmux:3`
  - Problem: tmux doesn't expand `#{session_name}` inside a script, so the check compares literal text and is always false.
  - Fix: compare `"$(tmux display-message -p '#S')"` with `spotify`.

- [ ] **The Docker test image has the same name as its base**
  - Where: `docker-compose.yml:3`
  - Problem: the built image is tagged `archlinux:latest`, which replaces the official image locally.
  - Fix: rename it, for example to `dotfiles-test`. Until then, use `docker compose up --build`.

## Fresh install

- [ ] **The Hyprland plugin isn't installed by any script**
  - Where: `config/hypr/plugins/` (ignored by git)
  - Problem: the Hyprland config doesn't load without `split-monitor-workspaces`, and its version isn't pinned.
  - Fix: add a setup script that clones a fixed commit, or use a git submodule.

- [ ] **Waybar isn't linked**
  - Where: `setup/symlinks.sh`
  - Fix: add `waybar:1` to `sections` and a matching `if` block.

- [ ] **Fonts aren't installed**
  - Where: `config/fonts/JBMCustom/`
  - Fix: link or copy them to `~/.local/share/fonts`, then run `fc-cache`. The Nerd Fonts used by Alacritty and Waybar are also needed.

- [ ] **The package list is incomplete**
  - Where: `setup/packages.sh`
  - Problem: it installs only `alacritty`, `kitty` and `tmux`. Hyprland, Waybar, zsh, fzf, wofi and others are missing. `kitty` has no config here and may not be needed.

- [ ] **oh-my-zsh isn't installed by any script**
  - Where: `config/zsh/zshrc:8`

- [ ] **`install.sh` doesn't run the full setup**
  - Where: `install.sh`
  - Problem: it only runs `packages.sh`. It also requires root, while the other scripts must run as the normal user.
  - Fix: run it as the normal user, let `packages.sh` call `sudo`, and add the other scripts.

## Improvements

- [ ] **Finish or remove `create_release`**: it checks its version argument, then does nothing (`config/bin/create_release`).
- [ ] **SDKMAN init**: pending TODO in `config/zsh/zshrc.dev:2`.
- [ ] **Back up before replacing**: `create_symlink` and `copy` delete the destination without a backup.
- [ ] **Repeated colours**: `install.sh` and `setup/packages.sh` define their own instead of sourcing `config/bin/colors`.
- [ ] **Fixed repo path**: `zshrc`, some aliases and `create_release` assume `~/.dotfiles`.
- [ ] **Misleading theme file name**: `config/zed/themes/gruvbox.json` contains "BT Light Soft".
