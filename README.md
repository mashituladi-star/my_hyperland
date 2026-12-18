# REAPER — Crimson Minimal Hyprland rice

A minimal, modern Hyprland desktop for Arch Linux, based on the red reaper / skull 4K wallpaper from Akspic. The visual system uses near-black charcoal, restrained crimson, warm off-white text and subtle translucent surfaces.

## Palette and visual assets

- Background: #100D10
- Surface: #171216
- Raised surface: #241A20
- Accent: #C52B43
- Deep accent: #702033
- Text: #EEE8E9
- Icon theme: Tela Circle red-dark
- GTK theme: Orchis Red Dark Compact
- Cursor theme: Vimix
- Fonts: JetBrainsMono Nerd Font and Noto Sans

## Included components

- Hyprland 0.57+ Lua configuration and Windows-inspired keyboard map
- Waybar top panel
- nwg-dock-hyprland bottom dock, styled to match
- Fuzzel launcher
- Tela Circle red-dark icons, Orchis GTK theme and Vimix cursors
- Kitty terminal, Mako notifications
- Hyprlock lock screen and Hypridle
- Akspic Reaper 3840×2160 wallpaper downloader and autostart

## Install

Review install.sh, then run:

    chmod +x install.sh
    ./install.sh

The installer targets Arch Linux, asks before installing packages, and backs up replaced folders to ~/.config/reaper-backups/.

After installation, log out and choose Hyprland in the display manager. If you installed no display manager, log in on a TTY and start the session with `Hyprland`. Autostart starts Waybar, Mako, Hypridle, the network tray applet, clipboard history, the dock and the wallpaper script.

The wallpaper is fetched on the target computer from Akspic and stored at:

    ~/.local/share/backgrounds/reaper-3840x2160.jpg

If Akspic is unreachable during first login, press Super+W to retry.

## Keybindings

| Keys | Action |
|---|---|
| Super + Return | Kitty terminal |
| Super + E | Thunar file manager |
| Super + R / Super + S | Fuzzel launcher / search |
| Super + I | Appearance settings |
| Super + B | Firefox |
| Super + L | Lock screen |
| Super + W | Retry/apply wallpaper |
| Super + V | Clipboard history |
| Super + Shift + S | Select-area screenshot |
| Print | Full screenshot |
| Alt + Tab | Cycle windows |
| Super + arrows | Focus in that direction |
| Super + Shift + arrows | Move window in that direction |
| Super + F | Fullscreen |
| Super + Space | Toggle floating |
| Super + D | Toggle special workspace named desktop |
| Super + M | Toggle dock |
| Super + 1…0 | Switch workspace 1…10 |
| Super + Shift + 1…0 | Move window to workspace 1…10 |
| Super + Shift + Esc | btop |

Media and brightness keys are enabled as well.

## Notes

- The repository is a configuration and install scaffold, not a prebuilt desktop image.
- Wallpaper download happens on the target computer. The editing environment could not retrieve the binary image directly, so the script downloads it on first session.
- Hyprland Lua configuration follows the 0.57 documentation, but has not been runtime-tested on the target laptop. Review the Lua file before relying on it for a critical session.
- The dock pins Firefox, Thunar, Kitty, Pavucontrol and nwg-look in the XDG cache file `nwg-dock-pinned`. The dock CSS uses nwg-dock-hyprland’s supported `-s` style filename option.

This rice does not install a full desktop environment or display manager.
