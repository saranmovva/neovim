-- VS Code (codicon) kind icons
local kind_icons = {
	Text = "\u{ea93}",
	Method = "\u{ea8c}",
	Function = "\u{ea8c}",
	Constructor = "\u{ea8c}",
	Field = "\u{eb5f}",
	Variable = "\u{ea88}",
	Class = "\u{eb5b}",
	Interface = "\u{eb61}",
	Module = "\u{ea8b}",
	Property = "\u{eb65}",
	Unit = "\u{ea96}",
	Value = "\u{ea95}",
	Enum = "\u{ea95}",
	Keyword = "\u{eb62}",
	Snippet = "\u{eb66}",
	Color = "\u{eb5c}",
	File = "\u{ea7b}",
	Reference = "\u{ea94}",
	Folder = "\u{ea83}",
	EnumMember = "\u{ea95}",
	Constant = "\u{eb5d}",
	Struct = "\u{ea91}",
	Event = "\u{ea86}",
	Operator = "\u{eb64}",
	TypeParameter = "\u{ea92}",
}

return {
	"saghen/blink.cmp",
	version = "1.*",
	event = "InsertEnter",
	dependencies = { "rafamadriz/friendly-snippets" },
	init = function()
		-- Match the old nvim-cmp look (re-applied after every :colorscheme)
		local hl = function(name, val) vim.api.nvim_set_hl(0, name, val) end
		local function apply()
		hl("Pmenu", { bg = "#1a1a1a", fg = "NONE" })
		hl("PmenuSel", { bg = "NONE", fg = "#ffffff" })
		hl("BlinkCmpLabelDeprecated", { strikethrough = true, fg = "#808080" })
		hl("BlinkCmpLabelMatch", { fg = "#569CD6" })
		hl("BlinkCmpKindVariable", { fg = "#9CDCFE" })
		hl("BlinkCmpKindInterface", { link = "BlinkCmpKindVariable" })
		hl("BlinkCmpKindText", { link = "BlinkCmpKindVariable" })
		hl("BlinkCmpKindFunction", { fg = "#C586C0" })
		hl("BlinkCmpKindMethod", { link = "BlinkCmpKindFunction" })
		hl("BlinkCmpKindKeyword", { fg = "#D4D4D4" })
		hl("BlinkCmpKindProperty", { link = "BlinkCmpKindKeyword" })
		hl("BlinkCmpKindUnit", { link = "BlinkCmpKindKeyword" })
		end
		apply()
		vim.api.nvim_create_autocmd("ColorScheme", { group = vim.api.nvim_create_augroup("UserBlinkHl", {}), callback = apply })
	end,
	opts = {
		keymap = {
			preset = "none",
			["<C-j>"] = { "select_next", "fallback" },
			["<C-k>"] = { "select_prev", "fallback" },
			["<Tab>"] = { "accept", "snippet_forward", "fallback" },
			["<S-Tab>"] = { "snippet_backward", "fallback" },
			["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
			["<C-e>"] = { "hide", "fallback" },
			["<C-b>"] = { "scroll_documentation_up", "fallback" },
			["<C-f>"] = { "scroll_documentation_down", "fallback" },
		},
		completion = {
			list = { selection = { preselect = false, auto_insert = false } },
			documentation = { auto_show = true, window = { border = "rounded" } },
			menu = {
				border = "none",
				-- in the `:` popup, start below Noice's bottom border instead of on top of it
				cmdline_position = function()
					local pos = vim.g.ui_cmdline_pos
					if not pos then return { vim.o.lines - math.max(vim.o.cmdheight, 1), 0 } end
					return { pos[1] - (vim.fn.getcmdtype() == ":" and 0 or 1), pos[2] }
				end,
				draw = {
					columns = { { "label", "label_description", gap = 1 }, { "kind_icon", "kind", gap = 1 } },
					components = {
						kind_icon = {
							text = function(ctx) return (kind_icons[ctx.kind] or ctx.kind_icon) .. " " end,
						},
					},
				},
			},
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
			per_filetype = { lua = { inherit_defaults = true, "lazydev" } },
			providers = {
				lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
			},
		},
		signature = { enabled = true },
	},
}
