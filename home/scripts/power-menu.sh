tile() { printf '<span size="xx-large">%s</span>\n%s' "$1" "$2"; }

selected=$(printf '%s|%s|%s|%s' \
  "$(tile '󰌾' Lock)" \
  "$(tile '󰍃' Logout)" \
  "$(tile '󰜉' Reboot)" \
  "$(tile '󰐥' Shutdown)" |
  rofi -dmenu -sep '|' -eh 3 -markup-rows -theme power -p "Power") || exit 0

case $selected in
  *Lock)     loginctl lock-session ;;
  *Logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
  *Reboot)   systemctl reboot ;;
  *Shutdown) systemctl poweroff ;;
esac
