vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspAttach", {}),
	callback = function(ev)
		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
		end
		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("gr", vim.lsp.buf.references, "References")
		map("<F12>", vim.lsp.buf.definition, "Go to definition")
		map("<F11>", vim.lsp.buf.references, "References")
		map("K", vim.lsp.buf.hover, "Hover")
		map("<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")

		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end
		if client and client:supports_method("textDocument/foldingRange") then
			vim.wo[0][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
		end
	end,
})

-- Pick up files changed on disk (e.g. edits made by Claude Code)
vim.o.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
	group = vim.api.nvim_create_augroup("UserAutoread", {}),
	callback = function()
		if vim.fn.mode() ~= "c" then vim.cmd("checktime") end
	end,
})

local group = vim.api.nvim_create_augroup("UserEditing", {})

vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function() vim.hl.on_yank({ timeout = 150 }) end,
})

-- Reopen files at the last cursor position
vim.api.nvim_create_autocmd("BufReadPost", {
	group = group,
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Terminals (Claude Code) live in their own window; keep them out of the tab/buffer list
vim.api.nvim_create_autocmd("TermOpen", {
	group = group,
	callback = function(ev) vim.bo[ev.buf].buflisted = false end,
})

-- Wrap long lines in Neogit's diffs (Neogit turns wrapping off after opening)
vim.api.nvim_create_autocmd("FileType", {
	group = group,
	pattern = { "NeogitStatus", "NeogitCommitView", "NeogitDiffView" },
	callback = function(ev)
		vim.schedule(function()
			for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
				vim.wo[win][0].wrap = true
				vim.wo[win][0].linebreak = true
			end
		end)
	end,
})

-- `nvim <folder>`: switch into the folder and show the dashboard instead of netrw
vim.api.nvim_create_autocmd("VimEnter", {
	group = group,
	callback = function()
		local dir = vim.fn.argv(0)
		if vim.fn.argc() ~= 1 or vim.fn.isdirectory(dir) == 0 then return end
		vim.schedule(function()
			vim.cmd.cd(vim.fn.fnameescape(dir))
			vim.cmd("%argdelete")
			local listing = vim.api.nvim_get_current_buf()
			local buf = vim.api.nvim_create_buf(false, true)
			vim.api.nvim_win_set_buf(0, buf)
			vim.api.nvim_buf_delete(listing, { force = true })
			Snacks.dashboard.open({ buf = buf, win = vim.api.nvim_get_current_win() })
		end)
	end,
})
