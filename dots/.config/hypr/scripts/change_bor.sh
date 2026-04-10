#!/bin/bash

# File to store the current index
INDEX_FILE="/tmp/hypr_border_index"

# Define your styles (Format: "Active_Border | Inactive_Border")
styles=(
  "rgb(ff6b6b) rgb(feca57) 45deg|rgb(2d1b00)"  # Sunset Blaze
    "rgb(a8edea) rgb(fed6e3) 135deg|rgb(1a2a2a)" # Cotton Candy
    "rgb(00d2ff) rgb(3a7bd5) 45deg|rgb(001a33)"  # Ocean Deep
    "rgb(f953c6) rgb(b91d73) 45deg|rgb(2a0020)"  # Hot Pink Neon
    "rgb(43e97b) rgb(38f9d7) 45deg|rgb(012a1a)"  # Matrix Green
    "rgb(fa709a) rgb(fee140) 45deg|rgb(2a1500)"  # Rose Gold
    "rgb(a18cd1) rgb(fbc2eb) 45deg|rgb(1a0a2a)"  # Lavender Dream
    "rgb(fd746c) rgb(ff9068) 45deg|rgb(2a0a00)"  # Ember
    "rgb(30cfd0) rgb(330867) 90deg|rgb(0a0015)"  # Deep Space
    "rgb(ffffff) rgb(aaaaaa) 45deg|rgb(111111)"  # Monochrome Frost
    "rgb(f5af19) rgb(f12711) 45deg|rgb(1a0500)"  # Fire & Gold
    "rgb(11998e) rgb(38ef7d) 45deg|rgb(001a10)"  # Emerald Sea
    "rgb(ee0979) rgb(ff6a00) 45deg|rgb(1a0500)"  # Neon Inferno
    "rgb(4facfe) rgb(00f2fe) 45deg|rgb(001a2a)"  # Ice Blue
    "rgb(667eea) rgb(764ba2) 45deg|rgb(0d0020)"  # Cosmic Purple
)

# Get current index or start at 0
if [ ! -f "$INDEX_FILE" ]; then
    current_index=0
else
    current_index=$(cat "$INDEX_FILE")
fi

# Calculate next index
next_index=$(( (current_index + 1) % ${#styles[@]} ))

# Get the color codes for the next style
IFS='|' read -r active inactive <<< "${styles[$next_index]}"

# Apply changes using hyprctl
hyprctl keyword general:col.active_border "$active"
hyprctl keyword general:col.inactive_border "$inactive"

# Save the new index
echo "$next_index" > "$INDEX_FILE"
