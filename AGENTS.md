# Dotfiles

Personal Arch Linux + Hyprland configuration. Files under `config/` are the source of truth and are symlinked into `$HOME`, so **editing a file here usually changes the live system immediately**.

## Map

| Path | What it is |
|---|---|
| `config/<app>/` | Configuration for one app |
| `config/bin/` | Personal commands, linked into `~/.local/bin` |
| `config/claude/`, `config/opencode/` | Global config for the AI agents, applied to every project |
| `setup/` | Install scripts: packages, symlinks, binaries, tmux plugins |
| `install.sh` | Root entry point; only runs `setup/packages.sh` |
| `Dockerfile`, `docker-compose.yml` | Arch container for testing the install |
| `docs/` | Documentation for agents and humans |

## Read before changing things

- [docs/architecture.md](docs/architecture.md): how files reach `$HOME`, cross-module dependencies
- [docs/modules.md](docs/modules.md): what every file does and where to make a change
- [docs/decisions.md](docs/decisions.md): why things are the way they are
- [docs/preferences.md](docs/preferences.md): apps, fonts, themes and keybinding style to match
- [docs/backlog.md](docs/backlog.md): known bugs and pending improvements

## Rules

### Safety
- Don't run `install.sh` or anything in `setup/` unless asked. They change the live system.
- `create_symlink` and `copy` run `rm -rf` on the destination. Check what is there before using them.
- Never link `~/.claude*` or `~/.config/opencode` as a whole. They hold credentials, history and machine state; link single items.
- Never commit secrets such as `service.json` or `.claude.json`.
- `config/hypr/plugins/` is a third-party clone ignored by git. Don't edit it.
- `config/claude/CLAUDE.md` holds the user's instructions for **all** projects. Rules for this repo only go in the root `AGENTS.md`.

### Code
- Add comments only for a non-obvious reason, a workaround or a risk, in one line. Keep existing section labels and TODOs.
- Bash scripts start with `#!/bin/bash` and `set -e`, resolve the repo from `BASH_SOURCE`, source `config/bin/colors` for output and quote paths.
- Hyprland is configured in Lua, not `hyprland.conf` syntax. Keep one concern per file.

### Git
- Work on `develop`. `main` receives merges, and releases use `release/x.y.z` branches.
- Commit subjects look like `feat: Added ...`, `fix: Updated ...` or `refactor: Move ...`, usually with no body.
- No AI attribution: no `Co-Authored-By` trailers and no "Generated with" lines.
- Commit or push only when asked. Leave unrelated uncommitted changes alone.

## Checking a change

There is no test suite. Use the check that fits the file:

| Files | Check |
|---|---|
| Bash scripts | `bash -n <file>` |
| `config/zsh/*` | `zsh -n <file>` |
| Lua | `luac -p <file>`, if installed |
| JSON | `jq -e . <file>` (fails on `.jsonc` files that contain comments) |
| Setup scripts | Run with a temporary `HOME`, never the real one |

## Keeping docs current

When you add, remove or move a module, link or script, update `docs/modules.md` and the link table in `docs/architecture.md`. Record a choice in `docs/decisions.md` only when its reason isn't obvious from the code.

Add bugs you find but weren't asked to fix to `docs/backlog.md`, and delete items once they're solved.
