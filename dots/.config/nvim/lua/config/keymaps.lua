local nvim_ctrl_l_rhs = vim.fn.maparg("<C-l>", "n")

local function disableArrowMaps()
	vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
	vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
	vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
	vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')
end

local function telescopeMaps()
	local builtin = require("telescope.builtin")
	vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find [f]iles" })
	vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live [g]rep" })
	vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope [b]uffers" })
	vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope [h]elp tags" })
	vim.keymap.set(
		"n",
		"<leader>fz",
		builtin.current_buffer_fuzzy_find,
		{ desc = "Telescope fu[z]zy find in current file" }
	)

	vim.keymap.set("n", "<leader>ft", ":TodoTelescope<CR>", { desc = "Telescope [t]odo comments" })

	vim.keymap.set("n", "<leader>fls", builtin.lsp_document_symbols, { desc = "Telescope find [s]ymbols" })
	vim.keymap.set(
		"n",
		"<leader>flS",
		builtin.lsp_dynamic_workspace_symbols,
		{ desc = "Telescope find [S]ymbols (entire workspace)" }
	)
end

local function dapMaps()
	local dap = require("dap")
	local dapview = require("dap-view")
	local dapui_widgets = require("dap.ui.widgets")
	-- Session
	-- TODO: reconsider binds
	vim.keymap.set("n", "<leader>bn", function()
		dap.continue({ new = true })
	end, { desc = "[N]ew session (DAP)" })
	vim.keymap.set("n", "<leader>bs", function()
		dap.terminate()
	end, { desc = "[S]top session (DAP)" })

	-- Breakpoints
	vim.keymap.set("n", "<F9>", function()
		dap.toggle_breakpoint()
	end, { desc = "Toggle breakpoint (DAP)" })
	-- a CTRLd FN key is the same as FN+24 (at least in kitty)
	-- using CTRL because it's a "controlled" breakpoint
	vim.keymap.set("n", "<F33>", function()
		dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
	end, { desc = "Set [c]onditional breakpoint (DAP)" })
	-- a shifted FN key is the same as FN+12 (at least in kitty, it is)
	vim.keymap.set("n", "<F21>", function()
		dap.set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
	end, { desc = "Set [l]ogpoint (DAP)" })
	vim.keymap.set("n", "<leader>bd", function()
		dap.clear_breakpoints()
	end, { desc = "[D]elete all breakpoints (DAP)" })

	-- Stepping
	vim.keymap.set("n", "<F5>", function()
		dap.continue()
	end, { desc = "[C]ontinue (DAP)" })
	vim.keymap.set("n", "<F10>", function()
		dap.step_over()
	end, { desc = "Step [o]ver (DAP)" })
	vim.keymap.set("n", "<F11>", function()
		dap.step_into()
	end, { desc = "Step [i]nto (DAP)" })
	vim.keymap.set("n", "<F12>", function() -- TODO: change to shift+f11
		dap.step_out()
	end, { desc = "Step o[u]t (DAP)" })

	-- Widgets
	vim.keymap.set({ "n", "v" }, "<leader>bh", function()
		dapui_widgets.hover()
	end, { desc = "[H]over (DAP)" })
	vim.keymap.set("n", "<leader>bm", function()
		dapview.toggle()
	end, { desc = "Toggle [m]enu (DAP)" })
	vim.keymap.set({ "n", "v" }, "<leader>bw", function()
		dapview.add_expr()
	end, { desc = "[W]atch expression (DAP)" })
end

-----------------
-- snacks.nvim --
-----------------
---@diagnostic disable: undefined-global
vim.keymap.set("n", "<leader>t", Snacks.terminal.open, { desc = "Open [t]erminal" })
vim.keymap.set("n", "<leader>og", Snacks.lazygit.open, { desc = "Open Lazy[g]it" })

-- maybe replace with :Undotree ??
vim.keymap.set("n", "<leader>u", Snacks.picker.undo, { desc = "[U]ndo history" })
---@diagnostic enable

---------
-- lsp --
---------
vim.keymap.set("n", "<leader>lr", ":lsp restart<CR>", { desc = "[R]estart LSP" })
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "[F]ormat file (LSP)" })
vim.keymap.set("n", "<leader>lh", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle inlay [h]ints (LSP)" })
vim.keymap.set("n", "<leader>li", ":checkhealth vim.lsp<CR>", { desc = "Get LSP [I]nfo" })

vim.keymap.set("n", "grd", function()
	vim.lsp.buf.definition()
end, { desc = "Go to [d]efinition" })

-----------------
-- diagnostics --
-----------------
vim.keymap.set("n", "<leader>ds", vim.diagnostic.open_float, { desc = "[S]how diagnostic" })
-- vim.keymap.set("n", "<leader>dt", function()
-- 	vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text })
-- end, { desc = "[T]oggle diagnostic messages" })
vim.keymap.set("n", "<leader>dt", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "[T]oggle diagnostics" })

-----------------------
-- window management --
-----------------------
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Focus upper window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Focus left window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Focus right window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Focus lower window" }) -- this conflicts with default CTRL-L clear bind and CTRL-L clear multicursor bind

vim.keymap.set("n", "<C-left>", "<C-w><", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-down>", "<C-w>-", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-up>", "<C-w>+", { desc = "Increase window height" })
vim.keymap.set("n", "<C-right>", "<C-w>>", { desc = "Increase window width" })

-------------
-- session --
-------------
local persistence = require("persistence")
vim.keymap.set("n", "<leader>sl", function()
	persistence.load({ last = true })
end, { desc = "Load the [l]ast session" })
vim.keymap.set("n", "<leader>ss", function()
	persistence.select()
end, { desc = "[S]elect a session" })

--------------
-- gitsigns --
--------------
vim.keymap.set("n", "<leader>gb", ":Gitsigns toggle_current_line_blame<CR>", { desc = "Show [g]it [b]lame for line" })
vim.keymap.set("n", "<leader>gl", ":Gitsigns blame<CR>", { desc = "Show [G]itsigns blame co[l]umn" })
vim.keymap.set({ "n", "v" }, "<leader>gs", ":Gitsigns stage_hunk<CR>", { desc = "[S]tage/unstage Git hunk" })
vim.keymap.set({ "n", "v" }, "<leader>gr", ":Gitsigns reset_hunk<CR>", { desc = "[R]eset Git hunk" })
-- these are g instead of c in order to not break diffmode
vim.keymap.set({ "n", "v" }, "[G", ":Gitsigns nav_hunk first<CR>", { desc = "Go to first git chunk" })
vim.keymap.set({ "n", "v" }, "[g", ":Gitsigns nav_hunk prev<CR>", { desc = "Go to previous git chunk" })
vim.keymap.set({ "n", "v" }, "]g", ":Gitsigns nav_hunk next<CR>", { desc = "Go to next git chunk" })
vim.keymap.set({ "n", "v" }, "]G", ":Gitsigns nav_hunk last<CR>", { desc = "Go to last git chunk" })
vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", { desc = "[P]review hunk changes" })

--------------
-- diffview --
--------------
vim.keymap.set("n", "<leader>gd", ":DiffviewToggle<CR>", { desc = "Toggle [d]iffview" })
vim.keymap.set("n", "<leader>gh", ":DiffviewFileHistory % --follow<CR>", {desc = "Git file [h]istory"})
vim.keymap.set("n", "<leader>gH", ":DiffviewFileHistory<CR>", {desc = "Git repo [H]istory"})

-----------
-- other --
-----------
vim.keymap.set("n", "<leader>ol", ":Lazy<CR>", { desc = "Open [L]azy.nvim" })
vim.keymap.set("n", "<leader>om", ":Mason<CR>", { desc = "Open [M]ason" })
vim.keymap.set("n", "<leader>m", function()
	require("conform").format()
end, { desc = "For[m]at" })
vim.keymap.set("n", "<leader>p", ":Markview splitToggle<CR>", { desc = "[P]review file" })
vim.keymap.set("n", "<leader>gc", ":BlameColumnToggle<CR>", { desc = "Show [g]it blame [c]olumn" })

vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>") -- unhighlights searches after pressing Esc, but still highlights future search requests
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<C-BS>", nvim_ctrl_l_rhs, { desc = "Clear and redraw the screen (CTRL-L)" })

vim.keymap.set("n", "<leader>e", ":Neotree reveal focus left<CR>", { desc = "Open Neotree" })
vim.keymap.set("n", "<leader>os", ":Neotree focus left document_symbols<CR>", { desc = "Open Neotree [s]ymbols" })

disableArrowMaps()
telescopeMaps()
dapMaps()
-- trouble.nvim and diffview-plus.nvim mappings are in their plugin file
