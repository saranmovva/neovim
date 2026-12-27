local function lsp_clients()
	local names = {}
	for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
		names[#names + 1] = c.name
	end
	return #names > 0 and ("\u{f013} " .. table.concat(names, ", ")) or ""
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			icons_enabled = true,
			theme = "auto",
			globalstatus = true,
			component_separators = "",
			section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" }, -- rounded pills
			disabled_filetypes = { statusline = { "snacks_dashboard" } },
		},
		sections = {
			lualine_a = { { "mode", icon = "\u{e7c5}" } },
			lualine_b = {
				{ "branch", icon = "\u{e725}" },
				{ "diff", symbols = { added = "\u{f067} ", modified = "\u{f111} ", removed = "\u{f068} " } },
			},
			lualine_c = {
				{ "filename", path = 1, symbols = { modified = " \u{f111}", readonly = " \u{f023}" } },
				{
					"diagnostics",
					symbols = { error = "\u{f057} ", warn = "\u{f071} ", info = "\u{f05a} ", hint = "\u{f0eb} " },
				},
			},
			lualine_x = {
				{ lsp_clients, color = { fg = "#a6e3a1" } },
				"aerial",
				{ "encoding", cond = function() return vim.bo.fileencoding ~= "utf-8" and vim.bo.fileencoding ~= "" end },
				{ "filetype", colored = true, icon_only = false },
			},
			lualine_y = { "progress" },
			lualine_z = { { "location", icon = "\u{f0c9}" } },
		},
	},
}
