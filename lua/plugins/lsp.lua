return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		local servers = { "cssls", "csharp_ls", "lua_ls", "tailwindcss", "ts_ls", "gopls" }
		require("mason-lspconfig").setup({
			ensure_installed = servers,
			automatic_enable = false,
		})

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
		vim.lsp.config("lua_ls", {
			settings = { Lua = { diagnostics = { globals = { "vim" } } } },
		})
		vim.lsp.enable(servers)
	end,
}
