#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/.local/share/backgrounds" "$HOME/Pictures/Screenshots"
start_once() {
  local process="$1"; shift
  if ! pgrep -x "$process" >/dev/null 2>&1; then "$@" >/dev/null 2>&1 & fi
}
start_once waybar waybar
start_once mako mako
start_once hypridle hypridle

# Apply cursor theme to the compositor and GTK settings to the user session.
hyprctl setcursor Vimix-cursors 24 >/dev/null 2>&1 || true
if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface gtk-theme "Orchis-Red-Dark-Compact" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface icon-theme "Tela-circle-red-dark" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-theme "Vimix-cursors" 2>/dev/null || true
  gsettings set org.gnome.desktop.interface cursor-size 24 2>/dev/null || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" 2>/dev/null || true
fi
start_once nm-applet nm-applet --indicator
start_once polkit-gnome-authentication-agent-1 /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1
# nwg-dock stores its pinned application list in XDG_CACHE_HOME.
CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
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

start_once nwg-dock-hyprland nwg-dock-hyprland -r -i 42 -p bottom -mb 12 -s "style.css" -c "fuzzel"
if ! pgrep -x wl-paste >/dev/null 2>&1; then wl-paste --watch cliphist store >/dev/null 2>&1 & fi
bash "$HOME/.config/hypr/scripts/wallpaper.sh" >/tmp/reaper-wallpaper.log 2>&1 &
