-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Both screens are 1080p at scale 1, so GTK/XWayland apps shouldn't be doubled.
local omarchy_gdk_scale = 1
local omarchy_monitor_scale = "auto"

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })

-- Laptop panel on the left, Samsung external (main) on the right.
-- Rates are the exact values from `hyprctl monitors all`.
hl.monitor({ output = "eDP-1", mode = "1920x1080@165.00", position = "0x0", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@143.98", position = "1920x0", scale = 1 })

-- Workspaces 1-5 live on the external monitor; 1 is its default.
for ws = 1, 5 do
  hl.workspace_rule({ workspace = tostring(ws), monitor = "HDMI-A-1", default = ws == 1 })
end
