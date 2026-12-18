# REAPER — Crimson Minimal

A modern, restrained Hyprland desktop for Arch Linux. The design is tuned around the red-and-black grim-reaper wallpaper: charcoal surfaces, restrained crimson accents, warm off-white text, rounded translucent panels and a centered dock.

## Target appearance

- Three separate translucent top-bar capsules: workspaces/brand on the left, clock in the center, system indicators on the right.
- Five persistent workspaces, with the active one highlighted in crimson.
- Centered bottom dock with Firefox, Thunar, Kitty, Pavucontrol and nwg-look.
- Matching Fuzzel launcher, Kitty terminal, Mako notifications and Hyprlock screen.
- Tela Circle red-dark application icons and Vimix cursors.
- GTK base theme: Orchis Dark Compact. The crimson accents are applied in Waybar, Fuzzel, Kitty, Mako, Hyprland borders and the dock.

## Palette

| Role | Color |
|---|---|
| Background | `#100D10` |
| Main surface | `#171216` |
| Raised surface | `#241A20` |
| Crimson accent | `#C52B43` |
| Deep crimson | `#702033` |
| Primary text | `#EEE8E9` |
| Muted text | `#A99BA0` |

## Components

- Hyprland 0.57+ Lua config: rounded windows, crimson gradient border, light blur, persistent workspaces, Windows-inspired keybinds.
- Waybar: left workspaces and REAPER mark, centered clock/date, right CPU/RAM/network/audio/battery/tray/power.
- nwg-dock-hyprland: centered bottom dock with matching dark glass CSS.
- Fuzzel: application launcher and power/clipboard menus.
- Tela Circle red-dark icons, Orchis Dark Compact GTK theme and Vimix cursors.
- Kitty, Mako, Hyprlock and Hypridle.

## Install

The base `install_arch` repository installs Arch Linux to a TTY and does not install a display manager. After the first boot, connect to the internet and clone this private repository using your authenticated GitHub access (SSH or GitHub CLI). For example:

```bash
gh auth login --git-protocol ssh
gh repo clone mashituladi-star/my_hyperland
cd my_hyperland
less install.sh
chmod +x install.sh
./install.sh
```

The installer installs the desktop packages, then backs up replaced configuration folders to `~/.config/reaper-backups/<timestamp>/` before copying the REAPER configs. If you answer no to package installation, it exits without changing configuration files.

It deliberately does not install or alter NetworkManager, network-manager-applet, a display manager, or system services. Your existing NetworkManager setup from the base Arch install remains untouched.

After installation, start the session from the TTY:

```bash
start-hyprland
```

## Wallpaper

The wallpaper script fetches the original Akspic file into:

```
~/.local/share/backgrounds/reaper-3840x2160.jpg
```

Press `Super + W` to retry or reapply it. If the network blocks Akspic but you already have the original image, copy it to that exact path and press `Super + W`. You can also set `REAPER_WALLPAPER=/absolute/path/to/image` before launching the script.

## Keybindings

| Keys | Action |
|---|---|
| Super + Return | Kitty terminal |
| Super + E | Thunar file manager |
| Super + R | Fuzzel application launcher |
| Super + I | GTK appearance settings (nwg-look) |
| Super + B | Firefox |
| Super + L | Lock screen |
| Super + W | Apply/retry wallpaper |
| Super + V | Clipboard history |
| Super + Shift + S | Select-area screenshot; save and copy PNG |
| Print | Full screenshot; save and copy PNG |
| Super + X | Power menu |
| Super + Shift + Esc | btop task manager |
| Alt + Tab | Cycle windows |
| Alt + F4 / Super + Q | Close active window |
| Super + arrows | Focus in that direction |
| Super + Shift + arrows | Move active window |
| Super + 1…0 | Switch workspace 1…10 |
| Super + Shift + 1…0 | Move window to workspace 1…10 |
| Super + Space | Toggle floating |
| Super + F | Fullscreen |
| Super + D | Toggle scratch workspace |
| Super + M | Toggle dock |
| Volume / brightness keys | Media and display controls |

## Notes

- This is a configuration repository, not a prebuilt desktop image.
- The selected package names are available in the Arch Linux repositories at the time of review.
- The blur is deliberately light for integrated graphics. Reduce or disable it in `hyprland.lua` if you prefer maximum battery life.
- The original 4K wallpaper is downloaded from Akspic at first session; the repository does not contain a reduced-resolution substitute.
- Hyprland's Lua API and Waybar options are written for the 0.57-era setup. This exact configuration has not been runtime-tested on the target laptop. Review the files before installing and keep the generated backup so the previous desktop can be restored.
