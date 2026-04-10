#!/usr/bin/env bash
set -e

echo "→ Removing unwanted packages..."

REMOVE=(alacritty)

for pkg in "${REMOVE[@]}"; do
  if pacman -Q "$pkg" &>/dev/null; then
    sudo pacman -Rns --noconfirm "$pkg"
    echo "  removed $pkg"
  else
    echo "  skip $pkg (not installed)"
  fi
done

echo "→ Wiping nvim config & data..."
rm -rf \
  ~/.config/nvim \
  ~/.local/share/nvim \
  ~/.local/state/nvim \
  ~/.cache/nvim
echo "  nvim dirs cleared"

echo "✓ Remove done"
