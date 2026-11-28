return {
	"greggh/claude-code.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = { "ClaudeCode", "ClaudeCodeContinue", "ClaudeCodeResume", "ClaudeCodeVerbose" },
	keys = {
		{ "<leader>ct", "<cmd>ClaudeCode<CR>", desc = "Toggle Claude Code" },
		{ "<leader>cC", "<cmd>ClaudeCodeContinue<CR>", desc = "Claude Code: continue last conversation" },
		{ "<leader>cv", "<cmd>ClaudeCodeVerbose<CR>", desc = "Claude Code: verbose" },
	},
	opts = {
		window = {
			split_ratio = 0.3,
			position = "botright vertical",
			enter_insert = true,
			hide_numbers = true,
			hide_signcolumn = true,
		},
		command = "claude",
		keymaps = {
			toggle = {
				normal = "<leader>ct",
				terminal = "<C-,>",
				variants = {
					continue = "<leader>cC",
					verbose = "<leader>cv",
				},
			},
			window_navigation = true,
			scrolling = true,
		},
	},
}
