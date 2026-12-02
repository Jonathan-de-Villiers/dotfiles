# Omarchy feel on macOS: handoff (2026-12-02)

Branch: `mac-omarchy` (not pushed). Nvim config deliberately untouched.

## Done
- Installed: AeroSpace, SketchyBar, JankyBorders, Ghostty, Raycast, eza, fzf, zoxide, btop, lazygit, bat, fd, jq.
  Trusted only `felixkratz/formulae/{sketchybar,borders}` (aerospace cask was already trusted).
- New stow packages (linked with `stow -t ~ <pkg>`):
  - `aerospace`: tiling + Command(⌘)-as-Super bindings (Omarchy layout). ⌘K shows the cheat sheet.
  - `sketchybar`: Waybar-style bar (workspaces, app, clock, cpu, volume, battery).
  - `borders`: Hyprland-style active borders.
  - `ghostty`: terminal; theme is included from `~/.local/state/omarchy-mac/current/ghostty.conf`.
  - `omarchy-mac`: themes (tokyo-night, catppuccin, gruvbox, nord, everforest, kanagawa),
    `shell.zsh` aliases, scripts `omarchy-theme`, `omarchy-keys`, `omarchy-macos-defaults`.
- `~/.zshrc` and `zsh/.zshrc` source `~/.config/omarchy-mac/shell.zsh`.
- Old yabai/skhd configs moved to `~/.config/yabai.bak`, `~/.config/skhd.bak` (services weren't running).
- macOS defaults applied; previous values in `~/.local/state/omarchy-mac/defaults-backup.txt`.
  Undo: `omarchy-macos-defaults undo`.
- Verified: Ghostty `+validate-config` passes; theme round-trip changes bar colour and btop theme.

## Left / needs Jonathan
- Grant AeroSpace Accessibility (System Settings > Privacy & Security > Accessibility), then `aerospace reload-config`.
- Raycast hotkey is ⌘Space (set via `defaults`, works).
- Log out/in once (key repeat, menu bar hide).
- Tune `outer.top` gap in `aerospace.toml` if windows overlap the bar (notch displays).

## Open questions
- Ghostty config reload uses `pkill -USR2 ghostty`; untested with windows open. Fallback ⌘⇧,.
- `sync-dotfiles.sh` uses GNU `find -printf`, which fails on macOS (pre-existing, not touched).
