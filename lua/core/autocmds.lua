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
