-- Catppuccin mocha with true-black backgrounds (OLED)
return {
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	opts = {
		flavour = "mocha",
		transparent_background = false, -- real #000000, not terminal-dependent
		show_end_of_buffer = false,
		dim_inactive = { enabled = false },
		styles = { comments = { "italic" }, conditionals = { "italic" } },
		color_overrides = {
			mocha = {
				-- #010101, not #000000: Neovim drops a bg that equals the terminal's own
				-- default bg, which would let terminal opacity show through. Invisible on OLED.
				base = "#010101",
				mantle = "#010101",
				crust = "#010101",
				surface0 = "#111111", -- cursorline, selections: just visible on black
				surface1 = "#1c1c1c",
				surface2 = "#2a2a2a",
			},
		},
		-- Gray line numbers and window dividers (the defaults vanish on black),
		-- plus the Noice command line: black popup, border/icon/title colored by mode
		custom_highlights = function(c)
			local hl = {
				LineNr = { fg = c.overlay0 },
				WinSeparator = { fg = c.overlay0 },
				NeoTreeWinSeparator = { fg = c.overlay0, bg = c.base },
				NoiceCmdlinePopup = { bg = c.base },
			}
			local kinds = { Cmdline = c.lavender, Lua = c.blue, Help = c.green, Filter = c.peach, Input = c.mauve }
			for kind, color in pairs(kinds) do
				hl["NoiceCmdlinePopupBorder" .. kind] = { fg = color }
				hl["NoiceCmdlinePopupTitle" .. kind] = { fg = c.base, bg = color, bold = true }
				hl["NoiceCmdlineIcon" .. kind] = { fg = color }
			end
			return hl
		end,
		integrations = {
			aerial = true,
			barbar = true,
			blink_cmp = true,
			flash = true,
			gitsigns = true,
			harpoon = true,
			indent_blankline = { enabled = true, scope_color = "lavender" },
			mason = true,
			native_lsp = { enabled = true },
			neotree = true,
			noice = true,
			rainbow_delimiters = true,
			snacks = { enabled = true },
			telescope = { enabled = true },
			treesitter = true,
			which_key = true,
			lsp_trouble = true,
			notify = false,
		},
	},
}
