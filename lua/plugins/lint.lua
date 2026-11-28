-- Only runs linters that are actually installed.
return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			go = { "golangcilint" },
		}
		vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
			group = vim.api.nvim_create_augroup("UserLint", {}),
			callback = function()
				local names = lint._resolve_linter_by_ft(vim.bo.filetype)
				names = vim.tbl_filter(function(n)
					local linter = lint.linters[n]
					local cmd = type(linter) == "function" and linter().cmd or (linter and linter.cmd)
					if type(cmd) == "function" then cmd = cmd() end
					return cmd and vim.fn.executable(cmd) == 1
				end, names)
				if #names > 0 then lint.try_lint(names) end
			end,
		})
	end,
}
