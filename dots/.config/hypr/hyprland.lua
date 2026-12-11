local mocha = require("styles.mocha")

local monitors = require("hyprland.monitors")
local visual = require("hyprland.visual")
local input = require("hyprland.input")
local keybinds = require("hyprland.keybinds")
local rules = require("hyprland.rules")
local autostart = require("hyprland.autostart")

monitors.monitors()
visual.visual(mocha)
input.input()
keybinds.keybinds()
rules.rules()
autostart.autostart()

-- environment variables moved to .config/uwsm/env-hyprland

-- nwg-displays
-- using pcall so that the files don't need to exist in order to use the config
pcall(require, "monitors")
pcall(require, "workspaces")
