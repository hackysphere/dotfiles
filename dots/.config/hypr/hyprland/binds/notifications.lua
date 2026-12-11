local M = {}

function M.notifications(mainMod)
	hl.bind("XF86NotificationCenter", hl.dsp.exec_cmd("dunstctl close"))
	hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl close"))
	hl.bind("SHIFT + XF86NotificationCenter", hl.dsp.exec_cmd("dunstctl set-paused toggle"))
	hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl set-paused toggle"))
	hl.bind("CTRL + XF86NotificationCenter", hl.dsp.exec_cmd("dunstctl action"))
	hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("dunstctl action"))
	hl.bind("ALT + XF86NotificationCenter", hl.dsp.exec_cmd("dunstctl history-pop"))
	hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd("dunstctl history-pop"))
end

return M
