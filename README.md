# Blue Horizon — Hyprland rice for Arch Linux

Dark navy desktop with restrained electric-blue accents.

## Components
- Hyprland Lua configuration
- Waybar panel
- Fuzzel launcher
- Kitty terminal theme
- Mako notifications
- Hyprlock + Hypridle
- Swaybg wallpaper (add your own at ~/.config/hypr/blue-horizon.png)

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
Super+Return terminal · Super+D launcher · Super+E file manager · Super+B browser · Super+Q close · Super+Ctrl+L lock · Super+1..0 workspaces · Print screenshot.
