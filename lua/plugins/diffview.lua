local close = { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Close diffview" } }

return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diff view" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
	},
	opts = {
		hooks = {
			-- Wrap long lines in the diff panes (diffview turns wrapping off)
			diff_buf_win_enter = function(_, winid)
				vim.wo[winid].wrap = true
				vim.wo[winid].linebreak = true
			end,
		},
		keymaps = {
			view = { close },
			file_panel = { close },
			file_history_panel = { close },
		},
	},
}
