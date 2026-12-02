-------------------
---- WINDOWS  ----
-------------------

---------------------------------------------------------------------
-- Suppress maximize requests from apps
---------------------------------------------------------------------

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

---------------------------------------------------------------------
-- Fix some dragging issues with XWayland
---------------------------------------------------------------------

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

---------------------------------------------------------------------
-- QuickShell Bar TUI Popups
-- Bar.qml launches: kitty --class tui-<cmd> --title <title> -e <cmd>
-- These should look like floating popup panels anchored near the bar.
---------------------------------------------------------------------

-- Wi-Fi manager (impala)
hl.window_rule({
	name = "tui-impala",
	match = { class = "tui-impala" },
	float = true,
	size = "680 420",
	center = true,
})

-- Bluetooth manager (bluetui)
hl.window_rule({
	name = "tui-bluetui",
	match = { class = "tui-bluetui" },
	float = true,
	size = "680 480",
	center = true,
})

-- Audio mixer (wiremix)
hl.window_rule({
	name = "tui-wiremix",
	match = { class = "tui-wiremix" },
	float = true,
	size = "700 440",
	center = true,
})

---------------------------------------------------------------------
-- File Manager
---------------------------------------------------------------------

hl.window_rule({
	name = "file-manager",
	match = { class = "org.gnome.Nautilus" },
	float = true,
	size = "950 620",
	center = true,
})

---------------------------------------------------------------------
-- Dialogs / Modals — always float + center
---------------------------------------------------------------------

hl.window_rule({
	name = "modal-dialogs",
	match = { modal = true },
	float = true,
	center = true,
})

---------------------------------------------------------------------
-- Picture-in-Picture
---------------------------------------------------------------------

hl.window_rule({
	name = "pip",
	match = { title = "^Picture.in.[Pp]icture$" },
	float = true,
	pin = true,
	size = "420 236",
	move = "100%-420 0",
	no_shadow = true,
})

---------------------------------------------------------------------
-- Polkit Authentication Agent
---------------------------------------------------------------------

hl.window_rule({
	name = "polkit",
	match = { class = "polkit-gnome-authentication-agent-1" },
	float = true,
	center = true,
	size = "480 260",
})

---------------------------------------------------------------------
-- XWayland windows — red border to tell them apart
---------------------------------------------------------------------

hl.window_rule({
	name = "xwayland-border",
	match = { xwayland = true },
	border_color = "rgb(fb4934) rgb(cc241d) 45deg",
})

---------------------------------------------------------------------
-- XDG File Pickers / Save dialogs
---------------------------------------------------------------------

hl.window_rule({
	name = "file-picker",
	match = { title = "^(Open|Save|Select|Choose|Export|Import)" },
	float = true,
	center = true,
	size = "800 520",
})

---------------------------------------------------------------------
-- Hyprshot / Screenshot
---------------------------------------------------------------------

hl.window_rule({
	name = "hyprshot",
	match = { class = "hyprshot" },
	no_shadow = true,
	no_blur = true,
})

----------------------------------------------------------------------
--- Quicklook Mpv and Imv
----------------------------------------------------------------------

hl.window_rule({
	name = "quicklook",
	match = { class = "imv", "mpv" },
	float = true,
	center = true,
	size = { 906, 515 },
	move = { 165, 254 },
})

----------------------------------------------------------------------
--- Obsidian
----------------------------------------------------------------------

hl.window_rule({
	name = "obsidian",
	match = { title = "Settings - Hassan - Obsidian 1.15.1", "Community plugins - Hassan - Obsidian 1.15.1" },
	float = true,
	center = true,
})

----------------------------------------------------------------------
--- BLIP
----------------------------------------------------------------------

hl.window_rule({
	name = "blip",
	match = { class = "MainKt" },
	float = true,
	center = true,
	border_size = 0,
})
