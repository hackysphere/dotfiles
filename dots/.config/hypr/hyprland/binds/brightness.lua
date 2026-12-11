local M = {}

function M.brightness(mainMod)
	hl.bind(
		"XF86MonBrightnessUp",
		hl.dsp.exec_cmd("swayosd-client --brightness=+5"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86MonBrightnessDown",
		hl.dsp.exec_cmd("swayosd-client --brightness=-5 --min-brightness=0"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"SHIFT + XF86MonBrightnessUp",
		hl.dsp.exec_cmd("swayosd-client --brightness=+1"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"SHIFT + XF86MonBrightnessDown",
		hl.dsp.exec_cmd("swayosd-client --brightness=-1 --min-brightness=0"),
		{ locked = true, repeating = true }
	)

	-- Keyboard backlight
	-- swayosd doesn't allow for selecting a brightness device
	hl.bind(
		mainMod .. "+ XF86MonBrightnessUp",
		hl.dsp.exec_cmd("brightnessctl -d '*kbd_backlight' set 20%+"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. "+ XF86MonBrightnessDown",
		hl.dsp.exec_cmd("brightnessctl -d '*kbd_backlight' set 20%-"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. "+ SHIFT + XF86MonBrightnessUp",
		hl.dsp.exec_cmd("brightnessctl -d '*kbd_backlight' set 5%+"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. "+ SHIFT + XF86MonBrightnessDown",
		hl.dsp.exec_cmd("brightnessctl -d '*kbd_backlight' set 5%-"),
		{ locked = true, repeating = true }
	)
end

return M
