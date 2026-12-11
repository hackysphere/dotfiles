local M = {}

function M.screenshots(mainMod)
	hl.bind("Print", hl.dsp.exec_cmd("pidof slurp || HYPRSHOT_DIR=~/Pictures/Screenshots hyprshot -z -m region"))
	hl.bind(
		"SHIFT + Print",
		hl.dsp.exec_cmd("pidof slurp || HYPRSHOT_DIR=~/Pictures/Screenshots hyprshot -z -m active -m output")
	)
	hl.bind(
		mainMod .. " + Print",
		hl.dsp.exec_cmd("pidof slurp || HYPRSHOT_DIR=~/Pictures/Screenshots hyprshot -z -m active -m window")
	)
	hl.bind(
		"XF86SelectiveScreenshot",
		hl.dsp.exec_cmd("pidof slurp || HYPRSHOT_DIR=~/Pictures/Screenshots hyprshot -z -m window")
	)
	hl.bind(
		"CTRL + Print",
		hl.dsp.exec_cmd("pidof slurp || HYPRSHOT_DIR=~/Pictures/Screenshots hyprshot -z -m region --clipboard-only")
	)
end

return M
