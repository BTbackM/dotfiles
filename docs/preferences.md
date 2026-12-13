# Preferences

Personal choices to match when extending the setup. The config files hold the exact values.

## Tools

| Role | Choice |
|---|---|
| OS / compositor | Arch Linux / Hyprland |
| Bar / launcher / wallpaper | Waybar / wofi / hyprpaper |
| Night light / screenshots | hyprsunset / hyprshot |
| Terminal | Alacritty; WezTerm is also configured |
| Multiplexer | tmux |
| Shell | zsh with oh-my-zsh, `robbyrussell` theme |
| Editor | Neovim as `$EDITOR` (its config isn't in this repo); Zed as GUI editor |
| Browser / music | Brave / Spotify app |
| System monitor / file manager | btop / ranger |
| AI agents | Claude Code and OpenCode, with engram for memory |
| Development | Flutter and Android, Node (NVM, pnpm, Yarn), Angular, Docker |

## Look

- **Minimal**: small gaps, slight rounding, no shadows or blur, no window decorations.
- **Fonts**: `JBM Custom` in Zed and WezTerm, JetBrainsMono Nerd Font in Alacritty, IosevkaTermSlab Nerd Font in Waybar.
- **Themes differ per app**: One Dark-style colours in Alacritty, Catppuccin Mocha in WezTerm, Gruvbox tones in tmux, Gruvbox in OpenCode, and the custom "BT Light Soft" in Zed, which runs in light mode.
- **tmux**: status bar at the bottom, with a blank line above it.

## Input

- Spanish keyboard layout (`es`), so check that a new binding is easy to type on it.
- Vim keys in Zed, on top of the JetBrains keymap.

### Hyprland (`SUPER` is the main modifier)

| Keys | Action |
|---|---|
| `SUPER` + `Return` / `B` / `space` | Terminal / browser / launcher |
| `SUPER` + `T` / `R` / `E` | btop / ranger / Neovim in a terminal |
| `SUPER` + `Q` / `F` | Close / fullscreen |
| `SUPER` + arrows | Move focus; add `SHIFT` to swap windows |
| `SUPER` + number | Go to workspace; `SHIFT` sends the window, `ALT` swaps contents |
| `SUPER` + `SHIFT` + `M` | Swap contents between monitors |
| `SUPER` + `SHIFT` + `J` / `K` | Move the window to the previous / next monitor |
| `SUPER` + `P` | Show or hide Spotify, which keeps playing while hidden; `SUPER` + `Q` quits it |
| `SUPER` + `S` | Region screenshot; `SHIFT` copies only, `ALT` captures a window |

The pattern: plain `SUPER` acts, `SHIFT` moves the window or gives a variant, and `ALT` gives a second variant.

### tmux (prefix `Ctrl-a`)

| Keys | Action |
|---|---|
| prefix + `\|` / `-` | Split side by side / stacked |
| `Alt` + arrows | Move between panes, no prefix |
| `Alt` + `n` / `p` | Next / previous window, no prefix |
| prefix + `Ctrl-j` | Session picker |
| prefix + `r` | Reload the config |
| prefix + `Ctrl-s` / `Ctrl-r` | Save / restore sessions (tmux-resurrect defaults) |

Windows and panes are numbered from 1.

## Shell aliases

Short and mnemonic, grouped by tool under a `# Tool` label: `g*` for Git, `t*` for tmux, `d*` for Docker, `p*` for pnpm, `y*` for Yarn, `cl*` for Claude. Before adding one, check that it doesn't hide an existing command.

## Working style

- Small scripts with clear output instead of a dotfiles framework.
- Comments only when they matter.
- Short commit subjects with no AI attribution.
