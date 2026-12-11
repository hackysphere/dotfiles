local M = {}

function M.input()
	hl.config({
		input = {
			-- only the first four layouts and variants are used (xkb limitation)
			kb_layout = "us,ru,fr,ca,jp,jp",
			kb_variant = ",,,,,kana",
			kb_model = "",
			-- must remove lv3:ralt_alt to enable altgr functionality (but it will disable ralt+arrow for browser navigation)
			kb_options = "compose:rctrl-altgr,lv3:ralt_switch,lv3:ralt_alt,grp:sclk_toggle", -- compose key (altgr + right ctrl) and keyboard switch with scroll lock (fn+K)
			follow_mouse = 1,
			sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

			touchpad = {
				natural_scroll = false,
			},
		},
	})

	hl.gesture({
		fingers = 3,
		direction = "horizontal",
		action = "workspace",
	})
	hl.gesture({
		fingers = 4,
		direction = "down",
		action = "fullscreen",
	})

	hl.device({
		name = "logitech-mx-master-3-1",
		accel_profile = "flat",
		sensitivity = -0.1,
	})

	hl.device({
		name = "logitech-m325",
		accel_profile = "flat",
		scroll_factor = 2.3, -- also remember to enable solaar to stop scroll wheel activating too much
	})
end

return M
