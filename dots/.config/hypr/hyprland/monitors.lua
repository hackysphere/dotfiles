local M = {}

M.monitor_list = {
	{ "desc:BOE 0x07C9", 1.2 }, -- thinkpad t14
	{ "desc:BOE 0x0BCA", 1.177 }, -- framework 13
	-- { "DP-4",         1.2 },   -- wacom; TODO: need to figure out how to name without leaking serial
}

function M.monitors()
	hl.monitor({
		output = "",
		mode = "preferred",
		position = "auto",
		scale = "auto",
	})

	-- asus monitor
	-- configuring this monitor is annoying
	hl.monitor({
		output = "desc:ASUSTek COMPUTER INC VA27D",
		mode = "highres",
		position = "auto-left",
		scale = "0.8",
		-- transform = 3, -- vertical monitor mode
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
