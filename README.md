# Blue Horizon — Hyprland rice for Arch Linux

Dark navy desktop with restrained electric-blue accents.

## Components
- Hyprland Lua configuration
- Waybar panel
- Fuzzel launcher
- Kitty terminal theme
- Mako notifications
- Hyprlock + Hypridle
- Reaper / crimson 4K wallpaper (downloaded from Akspic into `~/.local/share/backgrounds/`)
- Minimal dark UI with muted crimson accents and Windows-like keyboard shortcuts

## Install
Review `install.sh`, then run:

```bash
chmod +x install.sh
./install.sh
```

The installer targets Arch Linux, asks before installing packages, and backs up existing configs under `~/.config/blue-horizon-backups/`.

## Notes
The Hyprland configuration targets the Lua configuration API. Check the current Hyprland documentation for your installed version before deploying; upstream APIs can change. This configuration has not been runtime-tested on the target laptop yet.

## Keybinds
Super+Return terminal · Super+E file manager · Super+R launcher · Super+L lock · Super+W apply wallpaper · Super+I settings · Super+Shift+S snip screenshot · Super+V clipboard history · Alt+Tab switch window · Super+arrows focus · Super+Shift+arrows move windows · Super+1..0 workspaces.
