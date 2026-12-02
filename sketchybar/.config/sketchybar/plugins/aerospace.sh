#!/bin/bash
# Workspaces like Omarchy's Waybar: 1-5 always shown, 6-9 only when used.
# Focused = accent, has windows = normal text, empty = dim.
export PATH="/opt/homebrew/bin:$PATH"
source "$CONFIG_DIR/colors.sh"
focused="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
busy=" $(aerospace list-workspaces --monitor all --empty no | tr '\n' ' ') "
args=()
for sid in 1 2 3 4 5 6 7 8 9; do
  if [ "$sid" = "$focused" ]; then
    args+=(--set space.$sid drawing=on icon.color=$ACCENT_COLOR)
  elif [[ $busy == *" $sid "* ]]; then
    args+=(--set space.$sid drawing=on icon.color=$FG_COLOR)
  elif [ "$sid" -le 5 ]; then
    args+=(--set space.$sid drawing=on icon.color=$MUTED_COLOR)
  else
    args+=(--set space.$sid drawing=off)
  fi
done
sketchybar "${args[@]}"
