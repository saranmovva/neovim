return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	config = function()
		-- ts_ls (typescript-language-server) needs tsserver.js, which TypeScript 7 no longer ships,
		-- so it fails without a project-local TypeScript < 7. Use the native `tsc --lsp` server
		-- instead. mason still installs typescript-language-server: it bundles TypeScript 7.
		local servers = { "cssls", "html", "jsonls", "yamlls", "csharp_ls", "lua_ls", "tailwindcss", "tsc", "gopls" }
		local install = { "cssls", "html", "jsonls", "yamlls", "csharp_ls", "lua_ls", "tailwindcss", "ts_ls", "gopls" }

		-- Fallback `tsc` for projects without their own TypeScript 7 (project-local one still wins)
		local ts_bin = vim.fn.stdpath("data") .. "/mason/packages/typescript-language-server/node_modules/typescript/bin"
		if vim.uv.fs_stat(ts_bin) then vim.env.PATH = vim.env.PATH .. ":" .. ts_bin end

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
