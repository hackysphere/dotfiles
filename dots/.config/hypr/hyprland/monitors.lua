local M = {}

M.monitor_list = {
	{ "desc:BOE 0x07C9",                 1.2 }, -- thinkpad t14
	{ "desc:BOE 0x0BCA",                 1.177 }, -- framework 13
	{ "desc:ASUSTek COMPUTER INC VA27D", 1 }, -- asus monitor
	{ "DP-4",                            1.2 }, -- wacom; TODO: need to figure out how to name without leaking serial
}

function M.monitors()
	hl.monitor({
		output = "",
		mode = "preferred",
		position = "auto",
		scale = "auto",
	})


	for _, mon in ipairs(M.monitor_list) do
		hl.monitor({
			output = mon[1],
			mode = "highres",
			position = "auto",
			---@diagnostic disable-next-line: assign-type-mismatch
			scale = mon[2],
		})
	end
end

return M
