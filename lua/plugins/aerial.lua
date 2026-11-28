return {
	"stevearc/aerial.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	keys = { { "<leader>a", "<cmd>AerialToggle!<CR>", desc = "Symbol outline" } },
	opts = {
		backends = { "treesitter", "lsp", "markdown", "man" },
		layout = { max_width = { 40, 0.2 } },
	},
}
