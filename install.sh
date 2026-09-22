#!/usr/bin/env bash
# Dotfiles installer: Neovim (LazyVim) + Ghostty. Works on Ubuntu (apt) and Fedora (dnf).
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"

if command -v apt-get >/dev/null; then
  PM=apt
  sudo apt-get update
  sudo apt-get install -y git curl gcc make ripgrep fd-find fzf nodejs npm
  mkdir -p ~/.local/bin
  ln -sf "$(command -v fdfind)" ~/.local/bin/fd
elif command -v dnf >/dev/null; then
  PM=dnf
  sudo dnf install -y git curl gcc make ripgrep fd fzf nodejs npm
else
  echo "Unsupported distro: need apt or dnf" >&2; exit 1
fi

# tree-sitter CLI (no apt/dnf package) — needed by nvim-treesitter
if ! command -v tree-sitter >/dev/null; then
  sudo npm i -g tree-sitter-cli
fi

# Neovim >= 0.11 via upstream tarball (distro repos lag: Ubuntu ships 0.9.x)
if ! /usr/local/bin/nvim --version 2>/dev/null | grep -q "v0.1[12]"; then
  curl -L -o /tmp/nvim-linux-x86_64.tar.gz \
    https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
  sudo rm -rf /opt/nvim-linux-x86_64
  sudo tar -C /opt -xzf /tmp/nvim-linux-x86_64.tar.gz
  sudo chmod -R a+rX /opt/nvim-linux-x86_64
  sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
  rm /tmp/nvim-linux-x86_64.tar.gz
fi

# Link configs (backup existing first)
[ -e ~/.config/nvim ] && [ ! -L ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak.$(date +%Y%m%d)
mkdir -p ~/.config
ln -sfn "$REPO/nvim" ~/.config/nvim

mkdir -p ~/.config/ghostty
[ -e ~/.config/ghostty/config.ghostty ] && [ ! -L ~/.config/ghostty/config.ghostty ] \
  && mv ~/.config/ghostty/config.ghostty ~/.config/ghostty/config.ghostty.bak.$(date +%Y%m%d)
ln -sf "$REPO/ghostty/config.ghostty" ~/.config/ghostty/config.ghostty

echo "OK ($PM). Open nvim, wait for Mason/parsers (~3 min), then :checkhealth"
nvim --version | head -1
