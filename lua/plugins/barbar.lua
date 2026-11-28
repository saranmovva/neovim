return {
	"romgrk/barbar.nvim",
	dependencies = { "lewis6991/gitsigns.nvim", "nvim-tree/nvim-web-devicons" },
	init = function() vim.g.barbar_auto_setup = false end,
	keys = {
		{ "<A-h>", "<Cmd>BufferPrevious<CR>", silent = true, desc = "Previous buffer" },
		{ "<A-l>", "<Cmd>BufferNext<CR>", silent = true, desc = "Next buffer" },
		{ "<A-c>", "<Cmd>BufferClose<CR>", silent = true, desc = "Close buffer" },
		{ "<A-p>", "<Cmd>BufferPin<CR>", silent = true, desc = "Pin buffer" },
	},
	opts = {
		sidebar_filetypes = { ["neo-tree"] = { event = "BufWipeout" } },
	},
}
