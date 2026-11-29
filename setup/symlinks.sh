#!/bin/bash

set -e

dotfiles_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

source "$dotfiles_dir/config/bin/colors"

echo -e "Creating config symlinks: ${BGREEN}symlinks.sh${NC}"

"$dotfiles_dir/config/bin/copy" \
    "$dotfiles_dir/config/git/.gitconfig" \
    "$HOME/.gitconfig"

echo -e "Copied Git config to ${BLUE}~/.gitconfig${NC}"

"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/hypr/" \
    "$HOME/.config/hypr/"

echo -e "Linked Hypr config to ${BLUE}~/.config/hypr${NC}"

"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/zsh/zshrc" \
    "$HOME/.zshrc/"

echo -e "Linked ZSH config to ${BLUE}~/.zshrc${NC}"


"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/alacritty" \
    "$HOME/.config/alacritty"

echo -e "Linked Alacritty config to ${BLUE}~/.config/alacritty${NC}"

"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/tmux/tmux.conf" \
    "$HOME/.tmux.conf"

echo -e "Linked Tmux config to ${BLUE}~/.tmux.conf${NC}"

"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/zed" \
    "$HOME/.config/zed"

echo -e "Linked Zed config to ${BLUE}~/.config/zed${NC}"

"$dotfiles_dir/config/bin/create_symlink" \
    "$dotfiles_dir/config/wezterm" \
    "$HOME/.config/wezterm"

echo -e "Linked WezTerm config to ${BLUE}~/.config/wezterm${NC}"

for item in settings.json CLAUDE.md agents skills/rv; do
    "$dotfiles_dir/config/bin/create_symlink" \
        "$dotfiles_dir/config/claude/$item" \
        "$HOME/.claude/$item"
done

echo -e "Linked Claude config to ${BLUE}~/.claude${NC}"
