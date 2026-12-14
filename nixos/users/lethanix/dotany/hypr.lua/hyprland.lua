-- **********************************************
-- Ambxst
-- **********************************************
-- loadfile(os.getenv("HOME") .. "/.local/share/ambxst/hyprland.lua")()

-- **********************************************
-- Load files
-- **********************************************
local mochaColors = require('themes.catppuccin-mocha')

-- **********************************************
-- Monitors
-- **********************************************

-- Thinkpad Laptop
hl.monitor({
  output = "eDP-1",
  mode = "1920x1200@60",
  position = "0x0",
  scale = "1.2",
})

-- 2k Monitor
hl.monitor({
  output = "HDMI-A-1",
  mode = "1400x1050@60",
  position = "auto-left",
  scale = "1",
})

-- 4k Monitor
hl.monitor({
  output = "desc:ASUSTek COMPUTER INC VG28UQL1A S3LMTF198810",
  mode = "3840x2160@144",
  position = "auto-right",
  scale = "1.5",
})

-- Toolbox's Compose/Skiko renderer is X11-only. Keep Hyprland from scaling
-- its bitmap; the Home Manager launcher applies the monitor's AWT UI scale.
hl.config({
  xwayland = {
    force_zero_scaling = true,
  },
})

-- monitorv2 {
--   output = DP-1
--   mode = 3840x2160@144
--   position = auto-right
--   scale = 1.6666
-- }
--
-- TODO: migrate to lua
-- Asus Laptop
-- monitorv2 {
--   output = eDP-1
--   mode = 1920x1080@144
--   position = 0x0
--   scale = 1
-- }

-- **********************************************
-- Uncomment when running on battery
-- **********************************************
-- hl.config({ decoration = { blur = { enabled = false } } }) 
-- hl.config({ decoration = { shadow = { enabled = false } } })

-- **********************************************
-- Programs
-- **********************************************

local fileManager = "dolphin"
local browser = "firefox"
local terminal = "ghostty"
local menu = "pkill fuzzel || fuzzel"

local hyprCapturePlugin = "/etc/profiles/per-user/louis/lib/libhyprcapture.so"

local function setupHyprCapture()
	if hl.plugin.hyprcapture == nil then
		return
	end

	hl.bind("Print", function()
		hl.plugin.hyprcapture.open()
	end)
end

setupHyprCapture()

-- **********************************************
-- Env Vars
-- **********************************************

hl.env("HYPRCURSOR_THEME","catppuccin-mocha-mauve-cursors")
hl.env("HYPRCURSOR_SIZE","24")

-- Toolkit backend variables
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- XDG Specs
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Qt
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1") 
hl.env("QT_QPA_PLATFORM", "wayland;xcb") 
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1") 
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- **********************************************
-- Autostart
-- **********************************************

hl.on("hyprland.start", function()
	-- Plugins become available after the initial Lua config evaluation. Load
	-- HyprCapture, then reload once so its Lua API and Print binding are set.
	hl.exec_cmd("hyprctl plugin load " .. hyprCapturePlugin .. " && hyprctl reload")
	hl.exec_cmd("systemctl --user stop hyprland-session.target; systemctl --user start hyprland-session.target")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("kanata -c ~/.config/kanata/config.kbd")
	-- Fixes slow opening at startup (https://github.com/ghostty-org/ghostty/discussions/2978)
	-- hl.exec_cmd("ghostty --gtk-single-instance=true --quit-after-last-window-closed=false --initial-window=false")
end)

-- **********************************************
-- Input
-- **********************************************
hl.config({
	input = {
	      kb_layout = "",
	      kb_variant = "",
	      kb_model = "",
	      kb_options =  "",
	      kb_rules = "",

	      follow_mouse = 1,

	      touchpad = {
		  natural_scroll = true,
	      },

	      natural_scroll = true,

	      sensitivity = 0.2, -- -1.0 - 1.0, 0 means no modification.
	},
})

hl.device({
    name = "tpps/2-synaptics-trackpoint",
    sensitivity = -0.6,
})

hl.gesture({
	fingers = 3, 
	direction = "horizontal", 
	action = "workspace"
})

-- **********************************************
-- Look & Feel
-- **********************************************

local peach = 'rgba(' .. mochaColors.peachAlpha .. 'ee)'
local pink = 'rgba(' .. mochaColors.pinkAlpha .. 'ee)'
local mantle = 'rgba(' .. mochaColors.mantleAlpha .. 'ee)'

hl.config({
	general = {
	  gaps_in = 5,
	  gaps_out = 20,
	  border_size = 2, 

	  col = {
		  active_border = { colors = {peach, pink}, angle = 45 },
		  inactive_border = mochaColors.surface2,
	  },

	  -- Set to true enable resizing windows by clicking and dragging on borders and gaps
	  resize_on_border = false, 

	  -- Please see https://wiki.hypr.land/Configuring/Tearing/ before you turn this on 
	  allow_tearing = false,

	  layout = "master", -- dwindle, master,etc...
	},
	
	master = {
	    orientation = "right",
	},

	decoration = {
	  active_opacity = 1,
	  -- active_opacity = 0.95,
	  inactive_opacity = 0.85,

	  rounding = 10,
	  rounding_power = 2,

	  shadow = {
	      enabled = true,
	      range = 4,
	      render_power = 3,
	      color = mantle,
	  },

	  -- https://wiki.hypr.land/Configuring/Variables/#blur
	  blur = {
	      enabled = true,
	      size = 8,
	      passes = 2,
	      -- TODO: verify if this still works
	      -- new_optimizations = on
	      vibrancy = 0.1696,
	  },

	  dim_inactive = true,
	  dim_strength = 0.3,

	},

	animations = { enabled = true, },
})


-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
hl.config({
	dwindle = {
      -- TODO: verify update of this value
	  -- pseudotile = true, -- master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
	  preserve_split = true, -- you probably want this
	},
})

-- See https://wiki.hyprland.org/Configuring/Master-Layout/ for more
hl.config({
	master = {
	  new_status = "master",
	},
})

-- **********************************************
-- Keybindings
-- **********************************************
-- See https://wiki.hyprland.org/Configuring/Keywords/ for more
local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", function()
	hl.dispatch(hl.dsp.focus({ workspace = 2 }))
	hl.dispatch(hl.dsp.exec_cmd(terminal))
end)

hl.bind(mainMod .. " + W", function()
	hl.dispatch(hl.dsp.focus({ workspace = 1 }))
	hl.dispatch(hl.dsp.exec_cmd(browser))
end)

hl.bind(mainMod .. " + S", function()
	hl.dispatch(hl.dsp.focus({ workspace = 8 }))
	hl.dispatch(hl.dsp.exec_cmd("slack"))
end)

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- use when layout is not master:
-- hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) 
hl.bind(mainMod .. " + T", hl.dsp.layout("swapwithmaster master"))
-- hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("loginctl lock-session"))
-- hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind("ALT + CTRL + Q", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("ALT + CTRL + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Move focus with mainMod + vim keys
hl.bind(mainMod .. " + h",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j",  hl.dsp.focus({ direction = "down" }))

-- Resize the focused window with mainMod + Alt + vim keys
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }),  { repeating = true })
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.resize({ x = 0, y = 10, relative = true }),  { repeating = true })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Move active workspace to a relative monitor with mainMod + SHIFT + TAB
hl.bind(mainMod .. " + tab", hl.dsp.workspace.move({ monitor = "+1" }))
hl.bind(mainMod .. " + SHIFT + tab", hl.dsp.workspace.move({ monitor = "-1" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + M",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 3%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 3%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -n2 set 1%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -n2 set 1%-"),                  { locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%+"),                  { locked = true, repeating = true })
hl.bind("SHIFT + XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- **********************************************
-- Windows & Workspaces
-- **********************************************
-- See https://wiki.hypr.land/Configuring/Window-Rules/ for more
-- See https://wiki.hypr.land/Configuring/Workspace-Rules/ for workspace rules

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "PiP-floating-rule",
    match = { title = "^(Picture-in-Picture)$"},

    float = true,
    pin = true,
})
