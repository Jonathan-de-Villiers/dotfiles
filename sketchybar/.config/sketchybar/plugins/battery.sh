#!/bin/bash
info=$(pmset -g batt)
pct=$(echo "$info" | grep -Eo '[0-9]+%' | head -1 | tr -d %)
[ -z "$pct" ] && { sketchybar --set "$NAME" drawing=off; exit 0; }
source "$CONFIG_DIR/colors.sh"
color=$FG_COLOR
if echo "$info" | grep -q 'AC Power'; then icon="󰂄"
else
  case $pct in
    100|9[0-9]) icon="󰁹" ;; [6-8][0-9]) icon="󰂀" ;; [3-5][0-9]) icon="󰁾" ;;
    [1-2][0-9]) icon="󰁻" ;; *) icon="󰂃"; color=$RED_COLOR ;;
  esac
fi
sketchybar --set "$NAME" icon="$icon" icon.color=$color label="$pct%"
