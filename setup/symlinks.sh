#!/bin/bash

set -e

dotfiles_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

source "$dotfiles_dir/config/bin/colors"

# name:default (1 = enabled, 0 = disabled)
sections=(git:0 hypr:1 zsh:1 alacritty:1 tmux:1 zed:1 wezterm:1 opencode:1 claude-work:1 claude-personal:1)

declare -A enabled
for entry in "${sections[@]}"; do
    enabled[${entry%%:*}]=${entry##*:}
done

usage() {
    cat <<EOF
Usage: $0 [options]

Options:
  --<name>        Enable a section
  --no-<name>     Disable a section
  --only a,b,c    Enable only the listed sections
  --all           Enable every section
  -h, --help      Show this help

Sections (default):
EOF
    for entry in "${sections[@]}"; do
        state=on
        [[ ${entry##*:} == 0 ]] && state=off
        echo "  ${entry%%:*} ($state)"
    done
}

is_section() {
    [[ -n ${enabled[$1]+x} ]]
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            usage
            exit 0
            ;;
        --all)
            for name in "${!enabled[@]}"; do enabled[$name]=1; done
            ;;
        --only)
            if [[ $# -lt 2 ]]; then
                echo "Error: --only needs a comma-separated list" >&2
                exit 1
            fi
            for name in "${!enabled[@]}"; do enabled[$name]=0; done
            IFS=',' read -ra only <<< "$2"
            for name in "${only[@]}"; do
                if ! is_section "$name"; then
                    echo "Error: unknown section: $name" >&2
                    usage >&2
                    exit 1
                fi
                enabled[$name]=1
            done
            shift
            ;;
        --no-*)
            name=${1#--no-}
            if ! is_section "$name"; then
                echo "Error: unknown section: $name" >&2
                usage >&2
                exit 1
            fi
            enabled[$name]=0
            ;;
        --*)
            name=${1#--}
            if ! is_section "$name"; then
                echo "Error: unknown option: $1" >&2
                usage >&2
                exit 1
            fi
            enabled[$name]=1
            ;;
        *)
            echo "Error: unknown argument: $1" >&2
            usage >&2
            exit 1
            ;;
    esac
    shift
done

link() {
    "$dotfiles_dir/config/bin/create_symlink" "$@"
}

link_claude() {
    local dest=$1
    for item in settings.json CLAUDE.md agents skills/rv; do
        link "$dotfiles_dir/config/claude/$item" "$dest/$item"
    done
}

echo -e "Creating config symlinks: ${BGREEN}symlinks.sh${NC}"

if [[ ${enabled[git]} == 1 ]]; then
    "$dotfiles_dir/config/bin/copy" \
        "$dotfiles_dir/config/git/.gitconfig" \
        "$HOME/.gitconfig"
    echo -e "Copied Git config to ${BLUE}~/.gitconfig${NC}"
fi

if [[ ${enabled[hypr]} == 1 ]]; then
    link "$dotfiles_dir/config/hypr/" "$HOME/.config/hypr/"
    echo -e "Linked Hypr config to ${BLUE}~/.config/hypr${NC}"
fi

if [[ ${enabled[zsh]} == 1 ]]; then
    link "$dotfiles_dir/config/zsh/zshrc" "$HOME/.zshrc"
    echo -e "Linked ZSH config to ${BLUE}~/.zshrc${NC}"
fi

if [[ ${enabled[alacritty]} == 1 ]]; then
    link "$dotfiles_dir/config/alacritty" "$HOME/.config/alacritty"
    echo -e "Linked Alacritty config to ${BLUE}~/.config/alacritty${NC}"
fi

if [[ ${enabled[tmux]} == 1 ]]; then
    link "$dotfiles_dir/config/tmux/tmux.conf" "$HOME/.tmux.conf"
    echo -e "Linked Tmux config to ${BLUE}~/.tmux.conf${NC}"
fi

if [[ ${enabled[zed]} == 1 ]]; then
    link "$dotfiles_dir/config/zed" "$HOME/.config/zed"
    echo -e "Linked Zed config to ${BLUE}~/.config/zed${NC}"
fi

if [[ ${enabled[wezterm]} == 1 ]]; then
    link "$dotfiles_dir/config/wezterm" "$HOME/.config/wezterm"
    echo -e "Linked WezTerm config to ${BLUE}~/.config/wezterm${NC}"
fi

if [[ ${enabled[opencode]} == 1 ]]; then
    for item in commands opencode.jsonc cli.json opencode-quota; do
        link "$dotfiles_dir/config/opencode/$item" "$HOME/.config/opencode/$item"
    done
    echo -e "Linked OpenCode config to ${BLUE}~/.config/opencode${NC}"
fi

if [[ ${enabled[claude-work]} == 1 ]]; then
    link_claude "$HOME/.claude-work"
    echo -e "Linked Claude work config to ${BLUE}~/.claude-work${NC}"
fi

if [[ ${enabled[claude-personal]} == 1 ]]; then
    link_claude "$HOME/.claude-personal"
    echo -e "Linked Claude personal config to ${BLUE}~/.claude-personal${NC}"
fi
