require("config.options")

vim.diagnostic.config({
	severity_sort = true,
	underline = true,
	virtual_lines = false,
	virtual_text = true,
	float = {
		border = "rounded",
		source = true,
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = "󰌶 ",
		},
	},
	update_in_insert = true, -- updates while changing file/in insert mode
})

vim.filetype.add({
	extension = {
		caddy = "caddy",
		tf = "terraform",
	},
	filename = {
		Caddyfile = "caddy",
	},
})

local spellfile = require("nvim.spellfile")
spellfile.get("en")
spellfile.get("ru")

require("vim._core.ui2").enable()

require("config.lazy")
require("config.keymaps")
require("config.autocmds")
