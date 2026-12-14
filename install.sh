#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
APPLY_TERMINAL=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--terminal]

  (no args)    Symlink configs into $HOME (backs up anything it replaces).
  --terminal   Also apply the Ptyxis terminal profile via dconf (GNOME/Ptyxis).
  -h, --help   Show this help.
EOF
}

for arg in "$@"; do
  case "$arg" in
    --terminal) APPLY_TERMINAL=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $arg" >&2; usage; exit 1 ;;
  esac
done

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ]; then
    rm "$dest"
  elif [ -e "$dest" ]; then
    mkdir -p "$BACKUP"
    mv "$dest" "$BACKUP/$(basename "$dest")"
    echo "backed up  $dest -> $BACKUP/"
  fi
  ln -s "$src" "$dest"
  echo "linked     $dest -> $src"
}

link "$DOTFILES/bash/.bashrc"       "$HOME/.bashrc"
link "$DOTFILES/bash/.bash_aliases" "$HOME/.bash_aliases"
link "$DOTFILES/bash/.profile"      "$HOME/.profile"
link "$DOTFILES/tmux/.tmux.conf"    "$HOME/.tmux.conf"
link "$DOTFILES/vim/.vimrc"         "$HOME/.vimrc"
link "$DOTFILES/vim/.vim"           "$HOME/.vim"
link "$DOTFILES/nvim"               "$HOME/.config/nvim"

if [ "$APPLY_TERMINAL" -eq 1 ]; then
  if command -v dconf >/dev/null 2>&1; then
    mkdir -p "$BACKUP"
    dconf dump /org/gnome/Ptyxis/ > "$BACKUP/ptyxis.dconf"
    dconf load /org/gnome/Ptyxis/ < "$DOTFILES/terminal/ptyxis.dconf"
    echo "applied    Ptyxis profile (previous saved to $BACKUP/ptyxis.dconf)"
    echo "           Restart Ptyxis for changes to take effect."
  else
    echo "dconf not found; skipping Ptyxis terminal settings." >&2
  fi
fi

echo
echo "Done. Restart your shell or run: exec bash -l"
