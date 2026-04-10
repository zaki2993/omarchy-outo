#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Packages ────────────────────────────────────────────────
echo "→ Syncing package database..."
sudo pacman -Sy
echo "→ Installing pacman packages..."

PACMAN_PKGS=(
  go
  jdk-openjdk
  python
  python-pip
  tmux
  git
  claude-code
  gemini-cli
)

for pkg in "${PACMAN_PKGS[@]}"; do
  if pacman -Q "$pkg" &>/dev/null; then
    echo "  skip $pkg (already installed)"
  else
    sudo pacman -S --needed --noconfirm "$pkg"
    echo "  installed $pkg"
  fi
done

# ── Dotfiles ────────────────────────────────────────────────
echo "→ Symlinking dotfiles..."
bash "$DOTFILES_DIR/scripts/symlink.sh"

echo "✓ Install done"
