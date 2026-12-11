vim.api.nvim_create_autocmd({ "TextYankPost" }, {
	desc = "Highlight yanked text",
	-- create an autogroup so that this can't be "listened" to twice (in other words, make sure no double JS listeners get attached)
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.hl_op({timeout = 200})
	end,
})

local cursor_hl_aug = vim.api.nvim_create_augroup("lsp-cursor-highlight", {clear = true})
vim.api.nvim_create_autocmd({"CursorHold", "CursorHoldI"}, {
	desc = "Highlight references under cursor with LSP",
	group = cursor_hl_aug,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if client.server_capabilities.documentHighlightProvider then
				vim.lsp.buf.document_highlight()
				break
			end
		end
	end,
})
vim.api.nvim_create_autocmd({"CursorMoved", "CursorMovedI"}, {
	desc = "Unhighlight LSP references when cursor moves",
	group = cursor_hl_aug,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if client.server_capabilities.documentHighlightProvider then
				vim.lsp.buf.clear_references()
				break
			end
		end
	end,
})
