# dotfiles

Terminal, tmux, and vim/neovim configuration. Symlinked into `$HOME` by
`install.sh`, so edits in this repo are live and edits to the linked files land
back in the repo.

## Quick start (work laptop)

```sh
git clone <your-remote-url> ~/dotfiles
cd ~/dotfiles
./install.sh              # symlink configs
./install.sh --terminal   # optional: apply Ptyxis terminal profile (GNOME)
exec bash -l              # reload shell
```

Anything already at a target path is moved to `~/.dotfiles-backup/<timestamp>/`
before being replaced.

## What's included

| Source            | Installed to          | Notes                                  |
| ----------------- | --------------------- | -------------------------------------- |
| `bash/.bashrc`    | `~/.bashrc`           | prompt, history, portable `$HOME` PATH |
| `bash/.bash_aliases` | `~/.bash_aliases`  | `alias vim='nvim'`                     |
| `bash/.profile`   | `~/.profile`          | sources `.bashrc`, user bin paths      |
| `tmux/.tmux.conf` | `~/.tmux.conf`        | vim-style pane keys, top status bar    |
| `vim/.vimrc`      | `~/.vimrc`            | dark background                        |
| `vim/.vim/`       | `~/.vim`              | runtime dir (kept for vim)             |
| `nvim/`           | `~/.config/nvim`      | `init.lua`, custom statusline          |
| `nvim/colors/idletoes.lua` | (via nvim dir) | Idle Toes colorscheme              |
| `terminal/ptyxis.dconf` | applied via `--terminal` | Idle Toes palette, Ubuntu Mono 14, 190x46, dark |

## Requirements

- `bash`, `tmux`, `neovim` (and optionally `vim`)
- Ubuntu Mono font: `sudo apt install fonts-ubuntu`
- Ptyxis terminal (default on recent Ubuntu GNOME) for the terminal profile;
  applying uses `dconf`.

## Notes

- `nvim/init.lua` expects the `nvim-treesitter` plugin if present; it loads it
  if available and otherwise starts clean.
- The terminal profile is not a symlink: it lives in dconf. Re-run
  `./install.sh --terminal` after changing `terminal/ptyxis.dconf`.
- To re-export terminal settings after tweaking them in Ptyxis:
  `dconf dump /org/gnome/Ptyxis/ > terminal/ptyxis.dconf`
