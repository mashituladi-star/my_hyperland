#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CONFIG_HOME/reaper-backups/$STAMP"

[[ -d "$ROOT/.config" ]] || {
  echo "Missing .config directory. Run this script from the cloned repository." >&2
  exit 1
}
command -v pacman >/dev/null 2>&1 || {
  echo "This installer targets Arch Linux." >&2
  exit 1
}
command -v sudo >/dev/null 2>&1 || {
  echo "sudo is required to install packages." >&2
  exit 1
}

echo "REAPER — Crimson Minimal for Arch Linux"
echo "The installer will install desktop packages and back up replaced config folders."
echo "It will not install, enable, disable or reconfigure NetworkManager or a display manager."
read -r -p "Install the required packages with pacman? [Y/n] " answer
if [[ "$answer" =~ ^[Nn]$ ]]; then
  echo "No files were changed. Install the dependencies first, then rerun this script."
  exit 0
fi

sudo pacman -S --needed \
  hyprland waybar fuzzel kitty thunar firefox btop \
  libnotify mako hyprlock hypridle swaybg \
  xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  polkit-gnome pipewire pipewire-pulse wireplumber pavucontrol playerctl \
  wl-clipboard cliphist grim slurp brightnessctl \
  ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji ttf-font-awesome \
  qt5-wayland qt6-wayland \
  orchis-theme tela-circle-icon-theme-red vimix-cursors \
  nwg-dock-hyprland nwg-look curl file

mkdir -p "$CONFIG_HOME" "$BACKUP"
for item in hypr waybar fuzzel kitty mako hyprlock hypridle \
            nwg-dock-hyprland gtk-3.0 gtk-4.0; do
  if [[ -e "$CONFIG_HOME/$item" || -L "$CONFIG_HOME/$item" ]]; then
    mv -- "$CONFIG_HOME/$item" "$BACKUP/$item"
  fi
done

cp -a "$ROOT/.config/." "$CONFIG_HOME/"

# Avoid a glob failure under set -e if a future config revision has no scripts.
if [[ -d "$CONFIG_HOME/hypr/scripts" ]]; then
  find "$CONFIG_HOME/hypr/scripts" -maxdepth 1 -type f -name '*.sh' -exec chmod +x {} +
fi

mkdir -p "$HOME/.local/share/backgrounds" "$HOME/Pictures/Screenshots"

# GSettings helps GTK applications that do not read settings.ini directly.
if command -v gsettings >/dev/null 2>&1 \
   && gsettings list-schemas | grep -Fxq "org.gnome.desktop.interface"; then
  gsettings set org.gnome.desktop.interface gtk-theme "Orchis-Dark-Compact" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Tela-circle-red-dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-theme "Vimix-cursors" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-size 24 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
fi

echo
echo "Installed. Previous config folders are backed up in:"
echo "  $BACKUP"
echo
echo "The base Arch installer intentionally does not install a display manager."
echo "From a TTY, start the session with: start-hyprland"
echo "The first Hyprland session tries to fetch the original 3840x2160 wallpaper from Akspic."
echo "If network access blocks the download, copy your saved image to:"
echo "  $HOME/.local/share/backgrounds/reaper-3840x2160.jpg"
echo "Then press Super+W."
echo
echo "The installer did not change your existing network service or display-manager setup."
