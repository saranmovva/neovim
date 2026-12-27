-- Floating command line, search and message UI
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = { "MunifTanjim/nui.nvim" },
	opts = {
		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
		},
		presets = {
			bottom_search = true, -- classic bottom search bar
			command_palette = true, -- cmdline and popup menu together at the top
			long_message_to_split = true,
			lsp_doc_border = true,
		},
	},
}
