if [[ "${1:-}" == "--rebuild" ]]; then
  if sudo nixos-rebuild switch --flake "$FLAKE"; then
    notify-send "Theme switched" "Now using $2"
  else
    notify-send --urgency=critical "Theme switch failed" "nixos-rebuild exited with an error"
    read -r
  fi
  exit 0
fi

menu=""
for theme in $THEMES; do
  if [[ "$theme" == "$CURRENT_THEME" ]]; then
    menu+="$theme (current)"$'\n'
  else
    menu+="$theme"$'\n'
  fi
done

selected=$(printf '%s' "$menu" | rofi -dmenu -theme menu -p Theme -l "$(wc -w <<< "$THEMES")") || exit 0
selected=${selected% (current)}

[[ " $THEMES " == *" $selected "* && "$selected" != "$CURRENT_THEME" ]] || exit 0

sed -i -E "s/^([[:space:]]*theme[[:space:]]*=[[:space:]]*\")[^\"]*\"/\1$selected\"/" "$FLAKE/variables.nix"
"$TERMINAL" --title "Theme switcher" -e "$0" --rebuild "$selected" &
disown
