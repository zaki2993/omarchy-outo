#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOTS="$DOTFILES_DIR/dots"

link() {
  local src="$DOTS/$1"
  local dst="$HOME/$1"

  if [ ! -e "$src" ]; then
    echo "  WARN: $src not found, skipping"
    return
  fi

  mkdir -p "$(dirname "$dst")"

  # backup if exists and is not already our symlink
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "${dst}.bak"
    echo "  backed up $dst → ${dst}.bak"
  fi

  ln -sf "$src" "$dst"
  echo "  linked $1"
}

# shell & terminal
link ".zshrc"
link ".tmux.conf"
link ".config/ghostty/config"

# hypr — only replace what we own, leave the rest (shaders, etc.)
link ".config/hypr/hyprland.conf"
link ".config/hypr/bindings.conf"
link ".config/hypr/scripts"

# nvim — our full config
link ".config/nvim"
