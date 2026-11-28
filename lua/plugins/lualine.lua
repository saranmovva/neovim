return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			icons_enabled = true,
			theme = "tokyonight-night",
			component_separators = "|",
			section_separators = { left = "", right = "" },
		},
		sections = {
			lualine_c = { { "filename", path = 1 } },
			lualine_x = { "aerial", "encoding", "filetype" },
		},
	},
}
