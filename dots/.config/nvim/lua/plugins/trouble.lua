return {
	"folke/trouble.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {},
	cmd = "Trouble",
	keys = {
		-- add win.position=right to a command to make window appear on the right side
		{
			"<leader>xd",
			"<cmd>Trouble diagnostics toggle filter.buf=0 focus=true win.position=bottom<cr>",
			desc = "[D]iagnostics (Trouble)",
		},
		{
			"<leader>xs",
			"<cmd>Trouble symbols toggle focus=true win.position=left<cr>",
			desc = "[S]ymbols (Trouble)",
		},
		{
			"<leader>xi",
			"<cmd>Trouble lsp toggle focus=true win.position=left<cr>",
			desc = "LSP [i]nfo (Trouble)",
		},
		{
			"<leader>xt",
			"<cmd>Trouble todo toggle focus=true win.position=bottom<cr>",
			desc = "[T]ODOs (Trouble)",
		},
	},
}
