#!/usr/bin/env bash
set -e

THEMES_DIR="$HOME/.local/share/omarchy/themes"
mkdir -p "$THEMES_DIR"

declare -A THEMES=(
  ["omarchy-amekoji-theme"]="https://github.com/atif-1402/omarchy-amekoji-theme"
  ["omarchy-event-horizon-theme"]="https://github.com/OldJobobo/omarchy-event-horizon-theme"
  ["omarchy-nebulite-theme"]="https://github.com/atif-1402/omarchy-nebulite-theme"
)

echo "→ Installing omarchy themes..."

for name in "${!THEMES[@]}"; do
  url="${THEMES[$name]}"
  dest="$THEMES_DIR/$name"

  if [ -d "$dest" ]; then
    echo "  skip $name (already installed)"
  else
    git clone "$url" "$dest"
    echo "  installed $name"
  fi
done

# set default theme
DEFAULT="$THEMES_DIR/omarchy-amekoji-theme"
if [ -f "$DEFAULT/apply.sh" ]; then
  echo "→ Applying default theme (amekoji)..."
  bash "$DEFAULT/apply.sh"
fi

echo "✓ Themes done"
