mkdir -p "$SCREENSHOT_DIR"
file="$SCREENSHOT_DIR/screenshot-$(date +%Y%m%d-%H%M%S).png"

geometry=$(slurp) || exit 0

if ! grim -g "$geometry" "$file"; then
  notify-send --urgency=critical "Screenshot failed" "Could not capture the selected area"
  exit 1
fi

if wl-copy < "$file"; then
  notify-send --icon="$file" "Screenshot" "Saved to $file and copied to clipboard"
else
  notify-send --icon="$file" "Screenshot" "Saved to $file (clipboard copy failed)"
fi
