------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "0x0",
	scale = "1",
})
hl.monitor({ output = "eDP-1", disabled = true })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "foot"
local fileManagerGui = "luciole"
local fileManagerTui = terminal .. " -e yazi"

local ipc = "noctalia msg "
local menu = ipc .. "panel-toggle launcher"
local clipboard = ipc .. "panel-toggle clipboard"
local colorpicker = ipc .. "color-pick"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- See https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		layout = "master",
		gaps_in = 4,
		gaps_out = 8,
		float_gaps = 8,
		border_size = 2,
		resize_on_border = false,
		allow_tearing = false,
		snap = {
			enabled = true,
			respect_gaps = true,
		},
	},

	decoration = {
		rounding = 4,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = false,
		},
		blur = {
			enabled = false,
		},
	},

	animations = {
		enabled = true,
	},

	group = {
		auto_group = true,
		insert_after_current = true,
		groupbar = {
			render_titles = false,
			rounding = 4,
			round_only_edges = false,
			gaps_in = 4,
			gaps_out = 4,
			keep_upper_gap = false,
			indicator_height = 8,
		},
	},
})

-- Curves and Animations
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
-- stylua: ignore start
hl.curve("linear",    { type = "bezier", points = { { 0.00, 0 }, { 1.00, 1 } } })
hl.curve("easeOut",   { type = "bezier", points = { { 0.50, 0 }, { 0.75, 0 } } })
hl.curve("easeIn",    { type = "bezier", points = { { 0.25, 1 }, { 0.50, 1 } } })
hl.curve("easeInOut", { type = "bezier", points = { { 0.76, 0 }, { 0.24, 1 } } })
hl.curve("quick",     { type = "bezier", points = { { 0.15, 0 }, { 0.10, 1 } } })
hl.animation({ leaf = "global",               enabled = true, speed = 3, bezier = "linear" })
hl.animation({ leaf = "windows",              enabled = true, speed = 3, bezier = "linear", style = "slide" })
hl.animation({ leaf = "windowsIn",            enabled = true, speed = 3, bezier = "linear", style = "slide" })
hl.animation({ leaf = "windowsOut",           enabled = true, speed = 3, bezier = "linear", style = "slide" })
hl.animation({ leaf = "workspaces",           enabled = true, speed = 3, bezier = "easeInOut", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn",   enabled = true, speed = 3, bezier = "linear", style = "slide top" })
hl.animation({ leaf = "specialWorkspaceOut",  enabled = true, speed = 3, bezier = "linear", style = "slide bottom" })
hl.animation({ leaf = "zoomFactor",           enabled = true, speed = 7, bezier = "quick" })
-- stylua: ignore end

---------------
--- Layouts ---
---------------

hl.config({
	-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
	master = {
		mfact = 0.5,
		new_status = "slave",
		orientation = "left",
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		mouse_move_enables_dpms = false,
		key_press_enables_dpms = true,
		force_default_wallpaper = 0,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "altgr-intl",
		kb_options = "caps:escape",
		kb_model = "",
		kb_rules = "",

		sensitivity = 0,
		follow_mouse = 1,
	},
})

hl.gesture({ fingers = 3, mods = "SUPER", direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 2, mods = "SUPER", direction = "pinch", action = "cursorZoom", mode = "live" })

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- See https://wiki.hypr.land/Configuring/Basics/Binds/

-- System / Shell
hl.bind(mainMod .. " + ALT + Q", hl.dsp.exec_cmd(ipc .. "panel-toggle session"))
hl.bind(mainMod .. " + ALT + Z", hl.dsp.exec_cmd(ipc .. "bar-toggle"))
hl.bind(mainMod .. " + ALT + C", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center calendar"))
hl.bind(mainMod .. " + ALT + V", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center audio"))
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"))
hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center notifications"))
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center media"))
hl.bind(mainMod .. " + ALT + Comma", hl.dsp.exec_cmd(ipc .. "settings-toggle"))

-- Programs
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManagerGui))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManagerTui))
-- Utilities
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(colorpicker))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipboard))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(ipc .. "screenshot-region"))
hl.bind(mainMod .. " + CTRL + P", hl.dsp.exec_cmd(ipc .. "screenshot-window"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen"))

-- Windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- State
hl.bind(mainMod .. " + U", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + I", hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }))
hl.bind(mainMod .. " + O", hl.dsp.window.float({ action = "toggle" }))
-- Focus next/prev
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
-- Swap next/prev/master
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("swapnext"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapprev"))
hl.bind(mainMod .. " + M", hl.dsp.layout("swapwithmaster"))
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
-- Scroll through existing workspaces
hl.bind(mainMod .. " + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ workspace = "e+1" }))
-- Move window to next/prev existing workspace
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ workspace = "e+1" }))
-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
-- Special workspaces
hl.bind(mainMod .. " + Z", hl.dsp.workspace.toggle_special("1"))
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.window.move({ workspace = "special:1" }))
hl.bind(mainMod .. " + X", hl.dsp.workspace.toggle_special("2"))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.move({ workspace = "special:2" }))

-- Groups
hl.bind(mainMod .. " + Semicolon", hl.dsp.group.toggle())
hl.bind(mainMod .. " + TAB", hl.dsp.group.next())
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.group.prev())
hl.bind(mainMod .. " + CTRL + Semicolon", hl.dsp.window.move({ out_of_group = true }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.move({ into_group = "d" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.move({ into_group = "u" }))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.move({ into_group = "l" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.move({ into_group = "r" }))

-- Volume and Mic
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"), { locked = true, repeating = true })
hl.bind("CTRL + XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "mic-volume-up"), { locked = true, repeating = true })
hl.bind("CTRL + XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "mic-volume-down"), { locked = true, repeating = true })
hl.bind("CTRL + XF86AudioMute", hl.dsp.exec_cmd(ipc .. "mic-mute"), { locked = true, repeating = true })
-- Media
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(ipc .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(ipc .. "media previous"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(ipc .. "media toggle"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(ipc .. "media toggle"), { locked = true })
-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(ipc .. "brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"), { locked = true, repeating = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "center-all-floating-windows",
	match = {
		-- At least contain 1 character to exclude electron apps context/dropdown/tooltips menus
		class = ".+",
		title = ".+",
		float = true,
	},
	center = true,
})

hl.window_rule({
	name = "PiP-move-float-and-pin",
	match = { title = "Picture-in-Picture" },
	pin = true,
	float = true,
	size = { "monitor_w * 0.25", "monitor_h * 0.25" },
	move = { "(monitor_w/2)-(window_w/2)+16", 8 },
	border_size = 0,
})

hl.window_rule({
	name = "hyprland-share-picker-floating",
	match = { class = "hyprland-share-picker" },
	float = true,
	size = { 400, 600 },
})

hl.window_rule({
	name = "dont-share-special-workspace",
	match = { workspace = "special:2" },
	no_screen_share = true,
})

hl.window_rule({ workspace = "special:1", match = { class = ".*youtube-music" } })
hl.window_rule({ workspace = "special:2", match = { class = "com.obsproject.Studio" } })
hl.window_rule({ workspace = "3", match = { class = "steam" } })
hl.window_rule({ workspace = "4", match = { class = "vesktop" } })

-- force bitwarden popup to open floating
hl.on("window.title", function(w)
	local prefix = "Bitwarden"
	if w.title:sub(1, #prefix) == prefix then
		local monitor = hl.get_active_monitor()
		if monitor == nil then
			return
		end

		local win = { width = 480, height = 600 }
		local pos = { x = monitor.width - win.width - 40, y = (monitor.height - win.height) / 2 }

		hl.dispatch(hl.dsp.window.float({ action = "enable", window = w }))
		hl.dispatch(hl.dsp.window.resize({ x = win.width, y = win.height, relative = false, window = w }))
		hl.dispatch(hl.dsp.window.move({ x = pos.x, y = pos.y, relative = false, window = w }))
	end
end)

-- For Noctalia Color templates
require("noctalia").apply_theme()
