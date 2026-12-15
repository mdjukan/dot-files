#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

APT_PACKAGES=()

need_cmd() {
  local cmd="$1" pkg="$2"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    APT_PACKAGES+=("$pkg")
  fi
}

need_cmd git git
need_cmd tmux tmux
need_cmd curl curl
need_cmd wget wget
need_cmd tar tar
need_cmd unzip unzip
need_cmd g++ g++
need_cmd nvim neovim
need_cmd fc-list fontconfig
if command -v fc-list >/dev/null 2>&1 && ! fc-list | grep -qi "Ubuntu Mono"; then
  APT_PACKAGES+=("fonts-ubuntu")
fi

if [ "${#APT_PACKAGES[@]}" -gt 0 ]; then
  if command -v apt-get >/dev/null 2>&1; then
    echo "Installing missing packages: ${APT_PACKAGES[*]}"
    sudo apt-get update
    sudo apt-get install -y "${APT_PACKAGES[@]}"
  else
    echo "Missing packages: ${APT_PACKAGES[*]}" >&2
    echo "Install them with your system package manager and re-run." >&2
  fi
fi

if ! command -v nvim >/dev/null 2>&1; then
  echo "neovim is required but was not found" >&2
  exit 1
fi
if ! nvim --headless "+lua if vim.fn.has('nvim-0.11') == 0 then vim.cmd('cq') end" +qa >/dev/null 2>&1; then
  echo "neovim >= 0.11 is required" >&2
  exit 1
fi

link_path() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    local backup="${dst}.bak.$(date +%Y%m%d-%H%M%S)"
    mv "$dst" "$backup"
    echo "Backed up $dst -> $backup"
  fi
  ln -sfn "$src" "$dst"
}

link_path "$DOTFILES/bash/.bash_aliases" "$HOME/.bash_aliases"
link_path "$DOTFILES/tmux/.tmux.conf"    "$HOME/.tmux.conf"
link_path "$DOTFILES/vim/.vimrc"         "$HOME/.vimrc"
link_path "$DOTFILES/vim/.vim"           "$HOME/.vim"
link_path "$DOTFILES/nvim"               "$HOME/.config/nvim"

echo "Installing Neovim plugins from lazy-lock.json..."
nvim --headless "+Lazy! restore" +qa

echo "Ensuring clangd LSP server is installed..."
nvim --headless "+lua local reg = require('mason-registry'); local ok, p = pcall(reg.get_package, 'clangd'); if ok and p and not p:is_installed() then p:install():wait() end" +qa

echo "Done. Restart your shell/terminal to pick up changes."
