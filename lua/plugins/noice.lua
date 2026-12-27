-- Floating command line, search and message UI
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = { "MunifTanjim/nui.nvim" },
	opts = {
		cmdline = {
			format = {
				cmdline = { icon = ">", title = " Command " },
				lua = { title = " Lua " },
				help = { title = " Help " },
				filter = { title = " Shell " },
			},
		},
		views = {
			cmdline_popup = {
				border = { style = "rounded", padding = { 0, 2 } },
				size = { width = 70, height = "auto" },
			},
		},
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
