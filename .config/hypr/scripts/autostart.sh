#!/usr/bin/env bash
set -Eeuo pipefail

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
SCRIPT_DIR="$CONFIG_HOME/hypr/scripts"

start_once() {
  local process_name="$1"
  shift
  if ! pgrep -u "$(id -u)" -x "$process_name" >/dev/null 2>&1; then
    "$@" >/dev/null 2>&1 &
  fi
}

start_once waybar waybar
start_once mako mako
start_once hypridle hypridle

# Session agents and tray applet.
if command -v nm-applet >/dev/null 2>&1; then
  start_once nm-applet nm-applet --indicator
fi
if [[ -x /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 ]] \
   && ! pgrep -u "$(id -u)" -f '[p]olkit-gnome-authentication-agent-1' >/dev/null 2>&1; then
  /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 >/dev/null 2>&1 &
fi

# Apply installed cursor and GTK themes.
hyprctl setcursor "Vimix-cursors" 24 >/dev/null 2>&1 || true
if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface gtk-theme "Orchis-Dark-Compact" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Tela-circle-red-dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-theme "Vimix-cursors" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-size 24 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
fi

# Keep a predictable, centered dock with the same app icons every session.
mkdir -p "$CACHE_HOME"
if [[ ! -s "$CACHE_HOME/nwg-dock-pinned" ]]; then
  cat > "$CACHE_HOME/nwg-dock-pinned" <<'PINS'
firefox
thunar
kitty
pavucontrol
nwg-look
PINS
fi

if command -v nwg-dock-hyprland >/dev/null 2>&1; then
  # The executable name is longer than Linux's 15-character comm field;
  # match its full command line instead of using pgrep -x.
  if ! pgrep -u "$(id -u)" -f '[n]wg-dock-hyprland -r' >/dev/null 2>&1; then
    nwg-dock-hyprland -r -i 44 -p bottom -a center -l overlay -mb 12 -s "style.css" -c "fuzzel" >/dev/null 2>&1 &
  fi
fi

# Clipboard history daemon.
if command -v wl-paste >/dev/null 2>&1 && command -v cliphist >/dev/null 2>&1; then
  if ! pgrep -u "$(id -u)" -x wl-paste >/dev/null 2>&1; then
    wl-paste --watch cliphist store >/dev/null 2>&1 &
  fi
fi

# Apply the original 4K Akspic wallpaper (Super+W retries it at any time).
bash "$SCRIPT_DIR/wallpaper.sh" >/tmp/reaper-wallpaper.log 2>&1 &
