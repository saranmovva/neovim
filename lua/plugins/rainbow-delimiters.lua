-- Color matching brackets by nesting level (treesitter)
return {
	"HiPhish/rainbow-delimiters.nvim",
	event = { "BufReadPost", "BufNewFile" },
	init = function()
		-- Its vim query still uses the old misspelled `dictionnary` node, which the
		-- current vim parser renamed to `dictionary`. Skip vim until upstream catches up.
		vim.g.rainbow_delimiters = { blacklist = { "vim" } }
	end,
}
