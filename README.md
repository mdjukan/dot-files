# dotfiles

Terminal, tmux, and vim/neovim configuration. Symlinked into `$HOME` by
`install.sh`, so edits in this repo are live and edits to the linked files land
back in the repo.

## Quick start

```sh
git clone <your-remote-url> ~/dotfiles
cd ~/dotfiles
./install.sh              # symlink configs
exec bash -l              # reload shell
```

## What's included

| Source            | Installed to          | Notes                                  |
| ----------------- | --------------------- | -------------------------------------- |
| `bash/.bash_aliases` | `~/.bash_aliases`  | aliases only (`vim`, `ls`, `grep`, ...) |
| `tmux/.tmux.conf` | `~/.tmux.conf`        | vim-style pane keys, top status bar    |
| `vim/.vimrc`      | `~/.vimrc`            | dark background                        |
| `vim/.vim/`       | `~/.vim`              | runtime dir (kept for vim)             |
| `nvim/`           | `~/.config/nvim`      | `init.lua`, custom statusline          |
| `nvim/colors/idletoes.lua` | (via nvim dir) | Idle Toes colorscheme              |
| `terminal/ptyxis.dconf` | applied manually via dconf | Idle Toes palette, Ubuntu Mono 14, 164x39, dark |

## Requirements

- `bash`, `tmux`, `git`, `curl`, `wget`, `tar`, `unzip`, `g++`, `neovim >= 0.11`
  (and optionally `vim`); `install.sh` installs missing packages with `apt-get`
- Ubuntu Mono font: `sudo apt install fonts-ubuntu`
- Network access on first install for lazy.nvim plugins and Mason's `clangd`
- Ptyxis terminal (default on recent Ubuntu GNOME) for the terminal profile;
  applying uses `dconf`.

## Notes

- `nvim/init.lua` expects the `nvim-treesitter` plugin if present; it loads it
  if available and otherwise starts clean.
- Neovim plugins are managed with lazy.nvim, pinned in `nvim/lazy-lock.json`.
  `install.sh` bootstraps lazy.nvim, installs the locked plugins, and ensures
  Mason's `clangd` LSP server is installed for C/C++.
- File tree: `Ctrl+t` toggles nvim-tree, `<leader>o` (Space+o) focuses it.
- LSP (C/C++ via clangd): `gd` definition, `gD` declaration, `gi`
  implementation, `gy` type definition, `gr` references, `K` hover,
  `<leader>rn` rename, `<leader>ca` code action.
- The terminal profile is not a symlink: it lives in dconf. Apply it with
  `dconf load /org/gnome/Ptyxis/ < terminal/ptyxis.dconf`.
- To re-export terminal settings after tweaking them in Ptyxis:
  `dconf dump /org/gnome/Ptyxis/ > terminal/ptyxis.dconf`
