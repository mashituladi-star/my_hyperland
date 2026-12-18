#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
CONFIG_HOME="$HOME/.config"
if printenv XDG_CONFIG_HOME >/dev/null 2>&1; then CONFIG_HOME="$(printenv XDG_CONFIG_HOME)"; fi
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CONFIG_HOME/reaper-backups/$STAMP"

[[ -d "$ROOT/.config" ]] || { echo "Missing .config directory" >&2; exit 1; }
command -v pacman >/dev/null || { echo "This installer targets Arch Linux." >&2; exit 1; }

echo "REAPER — Crimson Minimal for Arch Linux"
echo "Review this script before running it."
read -r -p "Install required packages with pacman? [Y/n] " answer
if [[ ! "$answer" =~ ^[Nn]$ ]]; then
  sudo pacman -S --needed curl hyprland waybar fuzzel kitty thunar firefox btop \
    libnotify mako hyprlock hypridle swaybg xdg-desktop-portal-hyprland \
    xdg-desktop-portal-gtk polkit-gnome pipewire pipewire-pulse wireplumber \
    pavucontrol playerctl wl-clipboard cliphist grim slurp brightnessctl \
    networkmanager network-manager-applet ttf-jetbrains-mono-nerd noto-fonts \
    noto-fonts-emoji ttf-font-awesome qt5-wayland qt6-wayland orchis-theme \
    tela-circle-icon-theme-red vimix-cursors nwg-dock-hyprland nwg-look \
    gtk-engine-murrine gnome-themes-extra
fi

mkdir -p "$CONFIG_HOME" "$BACKUP"
for item in hypr waybar fuzzel kitty mako hyprlock hypridle nwg-dock-hyprland gtk-3.0; do
  if [[ -e "$CONFIG_HOME/$item" ]]; then mv "$CONFIG_HOME/$item" "$BACKUP/$item"; fi
done
cp -a "$ROOT/.config/." "$CONFIG_HOME/"
chmod +x "$CONFIG_HOME/hypr/scripts/"*.sh
mkdir -p "$HOME/.local/share/backgrounds" "$HOME/Pictures/Screenshots"

if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface gtk-theme "Orchis-Red-Dark-Compact" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Tela-circle-red-dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-theme "Vimix-cursors" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-size 24 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
fi

echo
echo "Installed. Previous configs backed up to: $BACKUP"
echo "Log out and select Hyprland. The first session will attempt the 4K wallpaper download."
echo "If the image cannot be reached, reconnect and press Super+W to retry."
