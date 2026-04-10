#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOTS="$DOTFILES_DIR/dots"

copy() {
  local src="$DOTS/$1"
  local dst="$HOME/$1"

  if [ ! -e "$src" ]; then
    echo "  WARN: $src not found, skipping"
    return
  fi

  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  cp -r "$src" "$dst"
  echo "  copied $1"
}

# shell & terminal
copy ".zshrc"
copy ".tmux.conf"
copy ".config/ghostty/config"

# hypr
copy ".config/hypr/hyprland.conf"
copy ".config/hypr/bindings.conf"
copy ".config/hypr/scripts"

# waybar
copy ".config/waybar"

# nvim
copy ".config/nvim"

echo "✓ Configs applied"
