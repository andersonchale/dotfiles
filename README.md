# dotfiles — LazyVim + Ghostty

Private, reusable setup. Clone on any machine, run installer, open `nvim`.

## Publish (once, from this PC)

```bash
cd ~/dotfiles
gh repo create dotfiles --private --source=. --push
```

## Fresh machine (e.g. Fedora)

```bash
gh repo clone andersonchale/dotfiles ~/dotfiles
~/dotfiles/install.sh
nvim   # wait ~3 min: Mason servers + treesitter parsers install themselves
```

## What's inside

- `nvim/` → `~/.config/nvim` (LazyVim + extras: markdown, typescript, angular, java, json, tailwind; `<leader>cP` PDF-opens in Evince, `<leader>cp` markdown browser preview)
- `ghostty/config.ghostty` → Catppuccin Macchiato, `Ctrl+Shift+Arrows` split nav
- `install.sh` — apt/dnf deps (rg, fd, fzf, node, gcc), tree-sitter-cli via npm, upstream Neovim tarball, symlinks with backup

## After pulling updates on a machine

```bash
cd ~/dotfiles && git pull
# nvim/lazyvim.json extras apply on next nvim start (:Lazy sync if needed)
```
