return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	cmd = "Neotree",
	dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
	keys = { { "<leader>e", "<cmd>Neotree position=left toggle<CR>", desc = "File tree" } },
	opts = {
		close_if_last_window = false,
		open_files_do_not_replace_types = { "terminal", "Trouble", "qf", "aerial", "neo-tree" },
		enable_git_status = true,
		enable_diagnostics = true,
		filesystem = {
			filtered_items = { visible = true, hide_dotfiles = false, hide_gitignored = false },
			follow_current_file = { enabled = false },
		},
		window = { position = "left", width = 40 },
		source_selector = { winbar = true, statusline = true },
	},
}
