local M = {}

function M.windows(mainMod)
	hl.bind(mainMod .. " + C", hl.dsp.window.close())
	hl.bind(mainMod .. " + F", hl.dsp.window.float())
	hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
	hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())
	hl.bind(mainMod .. " + CTRL + Escape", hl.dsp.window.kill())
	hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pin())
	hl.bind(mainMod .. " + T", hl.dsp.layout("togglesplit")) -- dwindle only

	-- Move focus with mainMod + arrow keys
	hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
	hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
	hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
	hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

	-- Move window with mainMod + SHIFT + CTRL + arrow keys
	hl.bind(mainMod .. " + SHIFT + CTRL + left", hl.dsp.window.move({ direction = "left" }))
	hl.bind(mainMod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ direction = "right" }))
	hl.bind(mainMod .. " + SHIFT + CTRL + up", hl.dsp.window.move({ direction = "up" }))
	hl.bind(mainMod .. " + SHIFT + CTRL + down", hl.dsp.window.move({ direction = "down" }))

	-- Switch between floating and tiled windows
	hl.bind(mainMod .. " + Return", function()
		if hl.get_active_window().floating then
			hl.dispatch(hl.dsp.window.cycle_next({ tiled = true }))
		else
			hl.dispatch(hl.dsp.window.cycle_next({ floating = true }))
		end
	end)
end

return M
