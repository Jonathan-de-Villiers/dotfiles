#!/bin/bash
# Colors come from the active omarchy theme (omarchy-theme <name>)
THEME="$HOME/.local/state/omarchy-mac/current/theme.sh"
[ -f "$THEME" ] || THEME="$HOME/.config/omarchy-mac/themes/tokyo-night/theme.sh"
source "$THEME"
export BAR_COLOR=0xf0$BG
export FG_COLOR=0xff$FG
export ACCENT_COLOR=0xff$ACCENT
export MUTED_COLOR=0xff$INACTIVE
export RED_COLOR=0xff$RED
