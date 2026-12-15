return {
	"folke/snacks.nvim",
	priority = 700, -- docs say 1000 but I don't think that's needed
	lazy = false,

	---@module 'snacks'
	---@type snacks.Config
	opts = {
		lazygit = { enabled = true },
		terminal = { enabled = true },
		picker = {
			enabled = true,
			hidden = true,
			ignored = true,
		},
		indent = {
			priority = 1,
			enabled = true,
			animate = {
				duration = {
					total = 100,
				},
			},
		},
		statuscolumn = {
			folds = {
				open = true,
				git_hl = true,
			},
		},
		scroll = {
			animate = {
				duration = { step = 10, total = 100 },
			},
		},
	},
}
