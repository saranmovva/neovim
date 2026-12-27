-- Installs formatters/linters/treesitter CLI via mason
return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "williamboman/mason.nvim" },
	event = "VeryLazy",
	opts = {
		ensure_installed = { "stylua", "prettier", "goimports", "eslint_d", "golangci-lint", "csharpier", "tree-sitter-cli", "tsc" },
	},
}
