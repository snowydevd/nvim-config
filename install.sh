#!/usr/bin/env bash
# Instala la config de Neovim + extras (kitty, fish) con symlinks.
# Hace backup de lo que ya exista en ~/.config/<x>.bak.<fecha>
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"

link() { # link <origen> <destino>
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ]; then rm "$dst"
  elif [ -e "$dst" ]; then mv "$dst" "$dst.bak.$TS"; echo "backup: $dst.bak.$TS"; fi
  ln -s "$src" "$dst"; echo "link: $dst -> $src"
}

if [ "${1:-}" = "--deps" ] && command -v pacman >/dev/null; then
  sudo pacman -S --needed neovim git kitty lazygit ripgrep fd nodejs npm python \
    rust tree-sitter-cli ttf-meslo-nerd unzip curl
fi

link "$DIR/nvim" "$HOME/.config/nvim"
link "$DIR/kitty" "$HOME/.config/kitty"
link "$DIR/fish/nvim.fish" "$HOME/.config/fish/conf.d/nvim.fish"

echo "Listo. Abrí nvim: lazy.nvim instala los plugins y Mason los LSP/formatters."
