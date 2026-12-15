return {
	"lewis6991/gitsigns.nvim",
	config = function()
		require("gitsigns").setup({
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "-" },
			},
			current_line_blame_opts = {
				delay = 200,
			},
			current_line_blame_formatter = "<author> • <author_time:%Y-%m-%d %H:%M> • <summary>",
			current_line_blame_formatter_nc = "Not Committed",
		})
		vim.api.nvim_set_hl(0, "GitSignsCurrentLineBlame", { link = "Comment" })
	end,
}
