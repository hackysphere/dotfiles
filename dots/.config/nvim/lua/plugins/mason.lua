-- this is the mason config
-- this is also the config for LSP
-- see conform for formatter-specific config
-- see nvim-lint for linter-specific config
-- see nvim-dap for DAP-specific config

return {
	"mason-org/mason-lspconfig.nvim",
	opts = {},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
		{
			"WhoIsSethDaniel/mason-tool-installer.nvim",
			opts = {
				auto_update = true,
				ensure_installed = {
					"html",
					"cssls",
					"biome",
					"astro",
					"svelte",
					"ts_ls",
					-- "oxfmt",  -- currently doesn't support svelte
					-- "oxlint",  -- currently doesn't support svelte
					"emmet_language_server",

					"ty",
					"ruff",
					"debugpy",
					-- "basedpyright",

					"gopls",
					"go-debug-adapter",

					"docker_language_server",
					"docker_compose_language_service",

					"lua_ls",
					"stylua",

					"yamlls",
					"jsonls",
					"jsonlint",
					"tombi",

					"ast_grep",
					"nixfmt",
					"terraformls",
				},
			},
		},
		{ "j-hui/fidget.nvim", opts = {} },
	},
}
