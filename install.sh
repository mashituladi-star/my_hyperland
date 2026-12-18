#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CONFIG_HOME/blue-horizon-backups/$STAMP"
[[ -d "$ROOT/.config" ]] || { echo "Missing .config directory" >&2; exit 1; }
command -v pacman >/dev/null || { echo "This installer targets Arch Linux." >&2; exit 1; }
PACKAGES=(curl hyprland waybar fuzzel kitty thunar firefox btop libnotify mako hyprlock hypridle swaybg xdg-desktop-portal-hyprland xdg-desktop-portal-gtk polkit-gnome pipewire pipewire-pulse wireplumber pavucontrol playerctl wl-clipboard cliphist grim slurp brightnessctl networkmanager network-manager-applet ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji ttf-font-awesome qt5-wayland qt6-wayland)
read -r -p 'Install packages with pacman? [Y/n] ' answer
if [[ ! "$answer" =~ ^[Nn]$ ]]; then sudo pacman -S --needed "${PACKAGES[@]}"; fi
mkdir -p "$CONFIG_HOME" "$BACKUP"
for item in hypr waybar fuzzel kitty mako hyprlock hypridle; do
  [[ ! -e "$CONFIG_HOME/$item" ]] || mv "$CONFIG_HOME/$item" "$BACKUP/$item"
done
cp -a "$ROOT/.config/." "$CONFIG_HOME/"
chmod +x "$CONFIG_HOME/hypr/scripts/"*.sh 2>/dev/null || true
mkdir -p "$HOME/.local/share/backgrounds"
if command -v curl >/dev/null; then
  curl -fL --retry 3 -A "Mozilla/5.0" -e "https://akspic.ru/" \\
    "https://img2.akspic.ru/attachments/crops/7/8/9/9/7/179987/179987-cherep-krasnyj-smert-kosa-kosoj-3840x2160.jpg" \\
    -o "$HOME/.local/share/backgrounds/reaper-3840x2160.jpg" || echo "Wallpaper download failed; press Super+W later to retry."
fi
echo "Installed. Previous configs: $BACKUP"
echo "Log out and select Hyprland, or start with: start-hyprland"
