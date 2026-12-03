# Omarchy feel on macOS: handoff (2026-12-02, updated 2026-12-03)

On `main`. Nvim config deliberately untouched.

## Done
- Installed: AeroSpace, SketchyBar, JankyBorders, Ghostty, Raycast, eza, fzf, zoxide, btop, lazygit, bat, fd, jq.
  Trusted only `felixkratz/formulae/{sketchybar,borders}` (aerospace cask was already trusted).
- Stow packages (linked with `stow -t ~ <pkg>`):
  - `aerospace`: tiling, ⌘ as Super in Omarchy's layout. ⌘K shows the cheat sheet.
    Workspaces 1-5 persistent. ⌘⇧S and Print Screen (F13) open Screenshot.
    Top gap is 10 on the notched built-in display, 42 elsewhere.
  - `sketchybar`: Waybar-style bar. Workspaces 1-5 always shown; clock on the far right
    (center is hidden by the notch).
  - `borders`: Hyprland-style active borders.
  - `ghostty`: terminal; theme included from `~/.local/state/omarchy-mac/current/ghostty.conf`.
  - `omarchy-mac`: themes (tokyo-night, catppuccin, gruvbox, nord, everforest, kanagawa),
    `shell.zsh` aliases, scripts `omarchy-theme`, `omarchy-keys`, `omarchy-macos-defaults`,
    and `Library/KeyBindings/DefaultKeyBinding.dict` (PC-style Home/End).
- `~/.zshrc` and `zsh/.zshrc` source `~/.config/omarchy-mac/shell.zsh`.
- Old yabai/skhd configs moved to `~/.config/yabai.bak`, `~/.config/skhd.bak`.
- `omarchy-macos-defaults apply` ran: Dock/menu bar auto-hide, key repeat, fewer animations,
  macOS ⌘⇧3 / ⌘⇧5 screenshot shortcuts off. Previous values in
  `~/.local/state/omarchy-mac/defaults-backup.txt`; `omarchy-macos-defaults undo` restores all.
- Raycast hotkey ⌘Space (Spotlight's was already off). Confirmed working by Jonathan.
- Only one macOS Space is used; AeroSpace workspaces replace Spaces.
- External "USB Keyboard" (0x1a2c:0x4fe8): no modifier remap, so Windows key = ⌘ (Super), Alt = ⌥.

## Left / needs Jonathan
- Log out/in once if key repeat or ⌘⇧3 still behave the old way.

## Open questions
- Ghostty config reload uses `pkill -USR2 ghostty`; untested with windows open. Fallback ⌘⇧,.
- Home/End bindings don't apply in Chrome (it ignores DefaultKeyBinding.dict).
- `sync-dotfiles.sh` uses GNU `find -printf`, which fails on macOS (pre-existing, not touched).
