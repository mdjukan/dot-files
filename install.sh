#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ln -sfn "$DOTFILES/bash/.bash_aliases" "$HOME/.bash_aliases"
ln -sfn "$DOTFILES/tmux/.tmux.conf"    "$HOME/.tmux.conf"
ln -sfn "$DOTFILES/vim/.vimrc"         "$HOME/.vimrc"
ln -sfn "$DOTFILES/vim/.vim"           "$HOME/.vim"
mkdir -p "$HOME/.config"
ln -sfn "$DOTFILES/nvim"               "$HOME/.config/nvim"
