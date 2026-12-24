local M = {}

function M.groups(mainMod)
	-- Groups (mainMod + ALT)
	-- No mod: move focus and enter/exit, SHIFT: move tab (like with regular windows)
	hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
	hl.bind(mainMod .. " + ALT + H", hl.dsp.group.prev())
	hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.group.prev())
	hl.bind(mainMod .. " + ALT + left", hl.dsp.group.prev())
	hl.bind(mainMod .. " + ALT + L", hl.dsp.group.next())
	hl.bind(mainMod .. " + Tab", hl.dsp.group.next())
	hl.bind(mainMod .. " + ALT + right", hl.dsp.group.next())
	hl.bind(mainMod .. " + ALT + SHIFT + H", hl.dsp.group.move_window({ forward = false }))
	hl.bind(mainMod .. " + ALT + SHIFT + left", hl.dsp.group.move_window({ forward = false }))
	hl.bind(mainMod .. " + ALT + SHIFT + L", hl.dsp.group.move_window({ forward = true }))
	hl.bind(mainMod .. " + ALT + SHIFT + right", hl.dsp.group.move_window({ forward = true }))
	hl.bind(mainMod .. " + ALT + K", hl.dsp.window.move({ out_of_group = true }))
	hl.bind(mainMod .. " + ALT + up", hl.dsp.window.move({ out_of_group = true }))
	hl.bind(mainMod .. " + ALT + J", hl.dsp.window.move({ into_group = "left" }))
	hl.bind(mainMod .. " + ALT + down", hl.dsp.window.move({ into_group = "left" }))
end

return M
