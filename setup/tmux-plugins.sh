#!/bin/bash

set -e

dotfiles_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

source "$dotfiles_dir/config/bin/colors"

plugins_dir="$HOME/.tmux/plugins"
tpm_dir="$plugins_dir/tpm"
tmux_conf="$HOME/.tmux.conf"

echo -e "Installing tmux plugins: ${BGREEN}tmux-plugins.sh${NC}"

if [[ ! -f $tmux_conf ]]; then
    echo -e "${RED}$tmux_conf not found, link it first with setup/symlinks.sh${NC}"
    exit 1
fi

if [[ -d $tpm_dir ]]; then
    echo -e "Tmux Plugin Manager already installed at ${BLUE}$tpm_dir${NC}"
else
    echo -e "Cloning Tmux Plugin Manager into ${BLUE}$tpm_dir${NC}"
    mkdir -p "$plugins_dir"
    git clone --depth 1 https://github.com/tmux-plugins/tpm "$tpm_dir"
fi

# Every `set -g @plugin 'user/repo'` line in the config
plugins=$(awk '/^[ \t]*set(-option)? +-g +@plugin/ { gsub(/'"'"'/, ""); gsub(/"/, ""); print $4 }' "$tmux_conf")

for plugin in $plugins; do
    # Branches (`user/repo#branch`) and full git URLs are left to TPM
    if [[ $plugin == *'#'* || $plugin == *'://'* ]]; then
        echo -e "${RED}$plugin is not a plain user/repo name, install it inside tmux with prefix + I${NC}"
        exit 1
    fi

    name="${plugin##*/}"
    name="${name%.git}"
    dest="$plugins_dir/$name"

    if [[ -d $dest ]]; then
        echo -e "Already installed ${BLUE}$name${NC}"
    else
        echo -e "Cloning ${BLUE}$plugin${NC} into ${BLUE}$dest${NC}"
        git clone --depth 1 "https://github.com/$plugin" "$dest"
    fi
done

echo -e "${BGREEN}Tmux plugins ready${NC}, reload with: tmux source-file ~/.tmux.conf"
