local windows = require("hyprland.binds.windows")
local workspaces = require("hyprland.binds.workspaces")
local groups = require("hyprland.binds.groups")

local audio = require("hyprland.binds.audio")
local brightness = require("hyprland.binds.brightness")
local notifications = require("hyprland.binds.notifications")
local screenshots = require("hyprland.binds.screenshots")

local zoom_bind = require("hyprland.binds.zoom-bind")
local mouse_keys = require("hyprland.binds.mouse-keys")

local M = {}

M.mainMod = "SUPER"
M.terminal = "kitty"
M.terminal2 = "ghostty"
M.shortcutApp = "loginctl lock-session"
M.shortcutApp2 = "fooyin"

function M.keybinds()
	windows.windows(M.mainMod)
	workspaces.workspaces(M.mainMod)
	groups.groups(M.mainMod)

	audio.audio(M.mainMod)
	brightness.brightness(M.mainMod)
	notifications.notifications(M.mainMod)
	screenshots.screenshots(M.mainMod)
	mouse_keys.mouse_keys(M.mainMod)
	zoom_bind.zoom(M.mainMod)

	-- Favorite/shortcut key
	hl.bind("XF86Favorites", hl.dsp.exec_cmd(M.shortcutApp))
	hl.bind("XF86AudioMedia", hl.dsp.exec_cmd(M.shortcutApp))
	hl.bind("SHIFT + XF86Favorites", hl.dsp.exec_cmd(M.shortcutApp2))
	hl.bind("SHIFT + XF86AudioMedia", hl.dsp.exec_cmd(M.shortcutApp2))

	-- Clipboard
	hl.bind(M.mainMod .. " + V", hl.dsp.exec_cmd("kitty --class clipse clipse"))
	hl.bind(
		M.mainMod .. " + SHIFT + V",
		hl.dsp.exec_cmd(
			"((echo 'yes' | fuzzel --dmenu --prompt 'clear clipboard?') && clipse -clear && notify-send -e -t 5000 'clipboard cleared');"
		)
	)

	-- Apps
	hl.bind(M.mainMod .. " + Q", hl.dsp.exec_cmd(M.terminal .. " --single-instance"))
	hl.bind(M.mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd(M.terminal2))
	hl.bind(M.mainMod .. " + CTRL + Q", hl.dsp.exec_cmd("kitten quick-access-terminal"))
	hl.bind(M.mainMod .. " + E", hl.dsp.exec_cmd("dolphin"))
	hl.bind(M.mainMod .. " + SPACE", hl.dsp.exec_cmd("fuzzel"))
	hl.bind(M.mainMod .. " + SHIFT + SPACE", hl.dsp.exec_cmd("vicinae open"))
	hl.bind("XF86Display", hl.dsp.exec_cmd("nwg-displays"))
	hl.bind(M.mainMod .. " + period", hl.dsp.exec_cmd("smile"))
	hl.bind(M.mainMod .. " + apostrophe", hl.dsp.exec_cmd(M.terminal .. " -e qalc"))
	hl.bind("XF86Calculator", hl.dsp.exec_cmd(M.terminal .. " -e qalc"))
	hl.bind(M.mainMod .. " + SHIFT + Escape", hl.dsp.exec_cmd(M.terminal .. " -e btop"))

	-- Commands
	hl.bind(M.mainMod .. " + M", hl.dsp.exec_cmd("pidof wlogout || wlogout"))
	hl.bind(M.mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("uwsm stop"))
	hl.bind(M.mainMod .. " + semicolon", hl.dsp.exec_cmd("loginctl lock-session"))
	hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("pidof wlogout || wlogout"))
	hl.bind(M.mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("killall waybar; uwsm app -- waybar"))
	hl.bind(M.mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("wpaperctl next"))
	hl.bind(M.mainMod .. " + B", hl.dsp.exec_cmd(".config/hypr/scripts/power-profiles.sh"))
end

return M
