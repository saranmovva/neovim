-- `main` branch: no lazy-loading, needs the tree-sitter CLI (installed via mason-tool-installer)
local parsers = { "json", "java", "css", "c_sharp", "go", "javascript", "typescript", "tsx", "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline" }

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	-- rebuild parsers when the plugin (and its queries) update, or they drift out of sync
	build = function() require("nvim-treesitter").update():wait(300000) end,
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup()
		if vim.fn.executable("tree-sitter") == 1 then
			ts.install(parsers)
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("UserTreesitter", {}),
			callback = function(ev)
				if pcall(vim.treesitter.start, ev.buf) then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
