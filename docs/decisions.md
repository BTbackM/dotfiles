# Decisions

Choices whose reasons aren't obvious from the code. Where a reason was never written down, this file says so.

## Installation

### Symlinks by default, a copy for Git
Links keep the repo and the live system in sync. `.gitconfig` is copied through a separate `copy` script, and its section is off by default. The reason wasn't recorded. In practice, changes to `~/.gitconfig` don't reach the repo.

### Whole directories where safe, single items where not
Alacritty, Hypr, Zed and WezTerm link their whole directory, so new files need no script change. `~/.claude*` and `~/.config/opencode` also hold credentials, history and installed dependencies, so only chosen items are linked. Linking the whole directory would delete that data.

### Trailing slashes are stripped before deleting
`rm -rf link/` can act on what the link points to instead of the link. `create_symlink` normalizes paths first so it can't delete the repo's own files.

### Sections in `symlinks.sh`
Each app can be enabled or disabled with a flag, so one config can be relinked without touching the others.

## Hyprland

### Workspace plugin loaded from a local clone
The plugin was briefly used through `hyprpm` and its compiled API. It is now loaded as a Lua package from `config/hypr/plugins/`, which was an explicit choice. The clone is ignored by git, so it isn't pinned to a version.

### Swap functions use the plugin's resolver
Each monitor has its own set of workspaces. `functions.lua` asks the plugin which real workspace an index refers to, so swaps stay on the right monitor.

### Spotify in a special workspace
Closing the Spotify app quits it and stops the music, so `SUPER + P` hides its window instead. This replaced a tmux popup running `spotify_player`: Spotify refuses the audio keys that player needs (`error audio key 0 1`, [librespot #1649](https://github.com/librespot-org/librespot/issues/1649)). `ncspot` and `spotifyd` use the same library.

### One file per concern
The original single `hyprland.lua` was split into monitors, settings, window rules and mappings.

## tmux

### Passthrough enabled
OpenCode wraps its clipboard (OSC 52) sequences for tmux passthrough. With `allow-passthrough` off, tmux drops them: the app reports a copy, but nothing reaches the clipboard.

### Plugins installed by script
`tmux-plugins.sh` reads the plugin list from `tmux.conf`, so the list lives in one place and a new machine doesn't need the interactive `prefix + I`. It rejects branches and full URLs, which TPM has to handle.

## Claude Code

### Two profiles, one config
`claude-work` and `claude-personal` keep separate logins and history but share the tracked config. On the current machine `~/.claude` links to `~/.claude-personal`, so plain `claude` is the personal profile. That link was made by hand.

### Plan and auto modes only
The setup copies OpenCode's plan/build switch: Opus plans and Sonnet executes, through `opusplan`. Bypass mode is disabled so one Shift+Tab goes from plan to auto. Effort can't differ per mode under `opusplan`, so both models use medium.

### `cl*` aliases
`cl`, `clp` and `clr` were chosen over `cc*` to avoid hiding the C compiler, `cc`.

### Settings can be overwritten
`/model` and `/effort` write to `settings.json`, which is linked to this repo. They can leave a diff here or replace the link with a regular file.

## OpenCode

### `/commit` is an OpenCode command
It began as a Claude skill. A command suits it better because it changes Git state and should run only when called. It runs as a subagent on a small model.

### Plugin config is tracked
Plugin settings live in the repo with the rest of the config. `opencode plugin add` replaces the `opencode.jsonc` link with a regular file. Copy that file back into `config/opencode/` **before** running `symlinks.sh`, which would delete it.

### Some files stay untracked
`service.json` holds a secret. `tui.json` and the local `plugins/` directory were also left out.

## Agent instructions

### `AGENTS.md` with a one-line `CLAUDE.md`
`AGENTS.md` is the single source. OpenCode reads it directly and ignores a `CLAUDE.md` beside it. Claude Code can also read it directly, but not if it finds another `CLAUDE.md` above the project, so the root `CLAUDE.md` imports it.
