-- af/if function, ac/ic class, aa/ia argument, ai/ii conditional, al/il loop
return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "VeryLazy",
	config = function()
		require("nvim-treesitter-textobjects").setup({
			select = { lookahead = true },
		})

		local select = require("nvim-treesitter-textobjects.select").select_textobject
		local objects = {
			af = "@function.outer", ["if"] = "@function.inner",
			ac = "@class.outer", ic = "@class.inner",
			aa = "@parameter.outer", ia = "@parameter.inner",
			ai = "@conditional.outer", ii = "@conditional.inner",
			al = "@loop.outer", il = "@loop.inner",
		}
		for lhs, query in pairs(objects) do
			vim.keymap.set({ "x", "o" }, lhs, function() select(query, "textobjects") end, { desc = "Select " .. query })
		end
	end,
}
