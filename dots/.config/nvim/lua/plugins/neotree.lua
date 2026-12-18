return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons", -- optional, but recommended
	},
	lazy = false,
	---@module 'neo-tree'
	---@type neotree.Config
	opts = {
		clipboard = {
			symb = "global",
		},
		filesystem = {
			filtered_items = {
				visible = true,
			},
		},
		window = {
			mappings = {
				["L"] = "toggle_node",
			},
		},
		sources = {
			"filesystem",
			"buffers",
			"git_status",
			"document_symbols",
		},
		source_selector = {
			sources = {
				{
					source = "filesystem",
					display_name = "󰉓 ",
				},
				{
					source = "buffers",
					display_name = "󰈚 ",
				},
				{
					source = "git_status",
					display_name = "󰊢 ",
				},
				{
					source = "document_symbols",
					display_name = " ",
				},
			},
			winbar = true,
			truncation_character = "…",
			content_layout = "center",
			tabs_layout = "equal",
		},
		document_symbols = {
			kinds = {
				Constant = { icon = "", hl = "Constant" },
				Variable = { icon = "", hl = "@variable" },
				Struct = { icon = "", hl = "Type" },
				Class = { icon = "", hl = "Include" },
				Method = { icon = "", hl = "Function" },
			},
			follow_cursor = true,
			follow_tree_cursor = true,
		},
		git_status = {
			symbols = {
				conflict = "",
			}
		},
	},
}
