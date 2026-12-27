return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		-- TypeScript uses the native `tsc --lsp` server (TypeScript 7+). mason-tools.lua installs it;
		-- a project-local TypeScript 7+ still wins.
		local servers = { "cssls", "html", "jsonls", "yamlls", "csharp_ls", "lua_ls", "tailwindcss", "tsc", "gopls" }
		local install = { "cssls", "html", "jsonls", "yamlls", "csharp_ls", "lua_ls", "tailwindcss", "gopls" }

		require("mason-lspconfig").setup({
			ensure_installed = install,
			automatic_enable = false,
		})

		vim.lsp.config("*", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
		vim.lsp.enable(servers)
	end,
}
