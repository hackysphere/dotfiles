local M = {}

function M.visual(catppuccin)
	hl.config({
		general = {
			gaps_in = 3,
			gaps_out = 10,

			border_size = 3,

			col = {
				active_border = {
					colors = { "#" .. catppuccin.sapphireAlpha .. "ee", "#" .. catppuccin.lavenderAlpha .. "ee" },
					angle = 45,
				},
				inactive_border = "#" .. catppuccin.surface0Alpha .. "aa",
			},

			-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
			resize_on_border = true,

			allow_tearing = false,

			layout = "master",
		},

		decoration = {
			rounding = 10,
			rounding_power = 2,

			-- Change transparency of focused and unfocused windows
			active_opacity = 1.0,
			inactive_opacity = 0.9,

			shadow = {
				enabled = true,
				range = 4,
				render_power = 3,
				color = "#1a1a1aee",
			},

			blur = {
				enabled = true,
				size = 4,
				passes = 1,
				vibrancy = 0.1696,
			},
		},

		animations = {
			enabled = true,
		},

		group = {
			col = {
				border_active = {
					colors = { "#" .. catppuccin.maroonAlpha .. "ee", "#" .. catppuccin.redAlpha .. "ee" },
					angle = 45,
				},
				border_inactive = "#" .. catppuccin.surface1Alpha .. "aa",
			},

			groupbar = {
				enabled = true,
				blur = true,
				indicator_height = 0,
				indicator_gap = 3,
				keep_upper_gap = false,

				-- this makes it easier to style by just showing text elements
				gradients = true,
				gradient_rounding = 15,
				gradient_rounding_power = 2,
				height = 24,

				font_size = 16,
				font_family = "Inter",
				text_color = "#" .. catppuccin.baseAlpha,
				text_color_inactive = "#" .. catppuccin.textAlpha,

				col = {
					active = "#" .. catppuccin.maroonAlpha .. "ee",
					inactive = "#" .. catppuccin.surface0Alpha .. "aa",
				},
			},
		},

		xwayland = {
			force_zero_scaling = true,
		},

		misc = {
			force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
			disable_splash_rendering = true,
			font_family = "Inter",
			enable_anr_dialog = true,
		},
	})

	-- Default curves and animations
	hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
	hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
	hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
	hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
	hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

	-- Default springs
	hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

	hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
	hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
	hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
	hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
	hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
	hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
	hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
	hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
	hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
	hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
	hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
	hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
	hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
	hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
	hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
	hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
	hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

	hl.config({
		-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
		dwindle = {
			preserve_split = true, -- You probably want this
		},

		-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
		master = {},

		-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
		scrolling = {
			fullscreen_on_one_column = true,
		},
	})
end

return M
