local M = {}

function M.rules()
	hl.workspace_rule({
		workspace = "s[true]",
		gaps_in = 10,
		gaps_out = 25,
	})

	-- Example window rules that are useful

	hl.window_rule({
		-- Ignore maximize requests from all apps. You'll probably like this.
		name = "suppress-maximize-events",
		match = { class = ".*" },

		suppress_event = "maximize",
	})

	hl.window_rule({
		-- Fix some dragging issues with XWayland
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

	-- Layer rules also return a handle.
	-- local overlayLayerRule = hl.layer_rule({
	--     name  = "no-anim-overlay",
	--     match = { namespace = "^my-overlay$" },
	--     no_anim = true,
	-- })
	-- overlayLayerRule:set_enabled(false)

	-- Hyprland-run windowrule
	hl.window_rule({
		name = "move-hyprland-run",
		match = { class = "hyprland-run" },

		move = "20 monitor_h-120",
		float = true,
	})

	-- Firefox/Zen PIP
	-- the scaling is completely wrong, but i have no clue how to get this to work, as zen doesn't preserve window sizes when reopening PIP
	hl.window_rule({
		match = { title = "^(Picture-in-Picture)$" },
		float = true,
		pin = true,
		opacity = "1 override",
		move = { "monitor_w - window_w - 10", "monitor_h - window_h - 10" },
		size = { "monitor_w * 0.3", "monitor_h * 0.3" },
	})

	-- xwaylandvideobridge
	hl.window_rule({
		match = { class = "^(xwaylandvideobridge)$" },
		opacity = "0.0 override",
		no_anim = true,
		no_blur = true,
		no_focus = true,
		no_initial_focus = true,
		workspace = "special:persistent-apps silent",
		max_size = { 1, 1 },
	})

	-- Zoom popup fix (so they don't close instantly)
	-- doesn't fix all popups because zoom can't use a normal naming scheme
	for _, zoom_title in ipairs({ "menu window", "Toolbar Menu", ".*popup", "confirm window", "Settings" }) do
		hl.window_rule({
			match = {
				class = "^(zoom)$",
				title = "^(" .. zoom_title .. ")$",
			},
			stay_focused = true,
			float = true,
		})
	end
	-- some zoom windows are persistently annoying, so don't focus them
	hl.window_rule({
		match = { class = "^(zoom)$", title = "^(annotate_toolbar)$" },
		float = true,
		opacity = 0,
		no_focus = true,
		no_initial_focus = true,
	})
	-- N++ (Steam) under Proton
	hl.window_rule({ match = { class = "^(steam_app_230270)$" }, fullscreen = true })

	-- Move Davmail to special workspace "persistent-apps"
	hl.window_rule({
		match = { class = "^(davmail-DavGateway)$" },
		workspace = "special:persistent-apps silent",
		tile = true,
	})

	-- Smile emoji popup
	hl.window_rule({ match = { class = "^(it.mijorus.smile)$" }, float = true, stay_focused = true })

	-- Clipse clipboard manager
	hl.window_rule({ match = { class = "^(clipse)$" }, float = true, stay_focused = true, size = { 622, 652 } })
end

return M
