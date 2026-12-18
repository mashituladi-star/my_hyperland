-- REAPER / CRIMSON MINIMAL
-- Hyprland 0.57+ Lua configuration.
-- Main palette: charcoal #100D10, crimson #C52B43, warm text #EEE8E9.

local terminal = "kitty"
local fileManager = "thunar"
local launcher = "fuzzel"
local browser = "firefox"

-- Cursor theme is installed by install.sh.
hl.env("XCURSOR_THEME", "Vimix-cursors")
hl.env("XCURSOR_SIZE", "24")

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 12,
    border_size = 2,
    col = {
      active_border = {
        colors = { "rgba(c52b43ff)", "rgba(702033ff)" },
        angle = 45,
      },
      inactive_border = "rgba(30272cff)",
    },
    resize_on_border = true,
    layout = "dwindle",
  },

  decoration = {
    rounding = 12,
    rounding_power = 2,
    active_opacity = 1.0,
    inactive_opacity = 0.96,
    shadow = {
      enabled = true,
      range = 16,
      render_power = 3,
      color = 0xaa000000,
    },
    -- Kept deliberately light for the MateBook's integrated Radeon graphics.
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.10,
    },
  },

  input = {
    kb_layout = "us,ru",
    kb_options = "grp:alt_shift_toggle",
    follow_mouse = 1,
    touchpad = {
      natural_scroll = true,
      disable_while_typing = true,
    },
  },

  animations = { enabled = true },
  dwindle = { preserve_split = true },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    force_default_wallpaper = 0,
  },
})

-- Smooth, restrained motion.
hl.curve("reaperEase", {
  type = "bezier",
  points = { { 0.16, 1.0 }, { 0.30, 1.0 } },
})
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "reaperEase" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "reaperEase", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4, bezier = "reaperEase", style = "popin 85%" })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "reaperEase" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "reaperEase", style = "fade" })

-- Five persistent workspaces keep the Waybar switcher complete on an empty desktop.
for i = 1, 5 do
  hl.workspace_rule({
    workspace = tostring(i),
    persistent = true,
    default = (i == 1),
  })
end

-- Windows-inspired shortcuts.
hl.bind("SUPER + Return", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + R", hl.dsp.exec_cmd(launcher))
hl.bind("SUPER + I", hl.dsp.exec_cmd("nwg-look"))
hl.bind("SUPER + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper.sh"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/clipboard-history.sh"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/screenshot.sh selection"))
hl.bind("Print", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/screenshot.sh full"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/power-menu.sh"))
hl.bind("SUPER + SHIFT + Escape", hl.dsp.exec_cmd("kitty -e btop"))

-- Window controls.
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind("ALT + Tab", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"))
hl.bind("SUPER + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen"))
hl.bind("SUPER + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + D", hl.dsp.workspace.toggle_special("scratch"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("pkill -RTMIN+1 -f '[n]wg-dock-hyprland -r'"))

-- Focus and move windows with the arrow keys.
hl.bind("SUPER + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + UP", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + DOWN", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + UP", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + DOWN", hl.dsp.window.move({ direction = "down" }))

-- Switch to workspaces 1–10; move the active window with Super+Shift.
for i = 1, 10 do
  local key = i % 10
  hl.bind("SUPER + " .. tostring(key), hl.dsp.focus({ workspace = tostring(i) }))
  hl.bind("SUPER + SHIFT + " .. tostring(key), hl.dsp.window.move({ workspace = tostring(i) }))
end

-- Mouse move/resize, like a conventional desktop window manager.
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media and brightness keys.
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Start the visual layer only after the compositor is ready.
hl.on("hyprland.start", function()
  hl.exec_cmd("bash ~/.config/hypr/scripts/autostart.sh")
end)
