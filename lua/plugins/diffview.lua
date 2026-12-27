local close = { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Close diffview" } }

return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diff view" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
	},
	opts = {
		keymaps = {
			view = { close },
			file_panel = { close },
			file_history_panel = { close },
		},
	},
}
