local M = {}

function M.audio(mainMod)
	-- Volume keys
	hl.bind(
		"XF86AudioRaiseVolume",
		hl.dsp.exec_cmd("swayosd-client --output-volume=+5"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioLowerVolume",
		hl.dsp.exec_cmd("swayosd-client --output-volume=-5"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"SHIFT + XF86AudioRaiseVolume",
		hl.dsp.exec_cmd("swayosd-client --output-volume=+1"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"SHIFT + XF86AudioLowerVolume",
		hl.dsp.exec_cmd("swayosd-client --output-volume=-1"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioMute",
		hl.dsp.exec_cmd("swayosd-client --output-volume=mute-toggle"),
		{ locked = true, repeating = true }
	)

	-- Microphone keys
	hl.bind(
		mainMod .. " + XF86AudioRaiseVolume",
		hl.dsp.exec_cmd("swayosd-client --input-volume=+5"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. " + XF86AudioLowerVolume",
		hl.dsp.exec_cmd("swayosd-client --input-volume=-5"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. " + SHIFT + XF86AudioRaiseVolume",
		hl.dsp.exec_cmd("swayosd-client --input-volume=+1"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		mainMod .. " + SHIFT + XF86AudioLowerVolume",
		hl.dsp.exec_cmd("swayosd-client --input-volume=-1"),
		{ locked = true, repeating = true }
	)
	-- for whatever reason swayosd doesn't work with toggling input devices..?
	hl.bind(
		mainMod .. " + XF86AudioMute",
		hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"XF86AudioMicMute",
		hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
		{ locked = true, repeating = true }
	)

	-- Player control
	hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
	hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
	hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
end

return M
