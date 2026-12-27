-- Dashboard on startup, nicer notifications, word-under-cursor highlighting
return {
	"folke/snacks.nvim",
	lazy = false,
	priority = 1000,
	keys = {
		{ "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
		{ "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Previous reference" },
		{ "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss notifications" },
	},
	opts = {
		bigfile = { enabled = true },
		notifier = { enabled = true, style = "compact" },
		words = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				header = table.concat({
					" ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
					" ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
					" ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
					" ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
					" ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
					" ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
				}, "\n"),
				keys = {
					{ icon = " ", key = "f", desc = "Find file", action = ":Telescope find_files" },
					{ icon = " ", key = "g", desc = "Live grep", action = ":Telescope live_grep" },
					{ icon = " ", key = "r", desc = "Recent files", action = ":Telescope oldfiles" },
					{ icon = " ", key = "s", desc = "Restore session", action = function() require("persistence").load() end },
					{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
	},
}
