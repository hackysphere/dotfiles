local M = {}

function M.workspaces(mainMod)
	-- Switch workspaces with mainMod + [0-9]
	-- Move active window to a workspace with mainMod + SHIFT + [0-9]
	for i = 1, 10 do
		local key = i % 10 -- 10 maps to key 0
		hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i, on_current_monitor = true }))
		hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, on_current_monitor = true }))
	end

	-- Move to another workspace with mainMod + CTRL + (arrows or vim motions)
	hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "-1", on_current_monitor = true }))
	hl.bind(mainMod .. " + CTRL + left", hl.dsp.focus({ workspace = "-1", on_current_monitor = true }))
	hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "+1", on_current_monitor = true }))
	hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ workspace = "+1", on_current_monitor = true }))

	-- Move a window to another workspace with mainMod + CTRL + SHIFT + (arrows or vim motions)
	hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.window.move({ workspace = "-1" }))
	hl.bind(mainMod .. " + CTRL + SHIFT + left", hl.dsp.window.move({ workspace = "-1" }))
	hl.bind(mainMod .. " + CTRL + SHIFT + L", hl.dsp.window.move({ workspace = "+1" }))
	hl.bind(mainMod .. " + CTRL + SHIFT + right", hl.dsp.window.move({ workspace = "+1" }))

	-- Special workspaces
	hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
	hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
	hl.bind(mainMod .. " + X", hl.dsp.workspace.toggle_special("persistent-apps"))
	hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.move({ workspace = "special:persistent-apps" }))

	-- Scroll through existing workspaces with mainMod + scroll
	hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1", on_current_monitor = true }))
	hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1", on_current_monitor = true }))

	-- Move/resize windows with mainMod + LMB/RMB and dragging
	hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
	hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
end

return M
