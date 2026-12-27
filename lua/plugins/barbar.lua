-- Run a buffer command from an editing window, never from a sidebar/terminal
-- (otherwise the file gets loaded into e.g. the Claude pane).
local side_ft = { ["neo-tree"] = true, aerial = true, Trouble = true, qf = true }
local function in_main_window(cmd)
	return function()
		local function is_main(win)
			local buf = vim.api.nvim_win_get_buf(win)
			return vim.api.nvim_win_get_config(win).relative == ""
				and vim.bo[buf].buftype == ""
				and not side_ft[vim.bo[buf].filetype]
		end
		if not is_main(0) then
			local prev = vim.fn.win_getid(vim.fn.winnr("#"))
			local target = (prev ~= 0 and is_main(prev)) and prev
				or vim.iter(vim.api.nvim_tabpage_list_wins(0)):find(is_main)
			if target then vim.api.nvim_set_current_win(target) end
		end
		vim.cmd(cmd)
	end
end

return {
	"romgrk/barbar.nvim",
	dependencies = { "lewis6991/gitsigns.nvim", "nvim-tree/nvim-web-devicons" },
	init = function() vim.g.barbar_auto_setup = false end,
	keys = {
		{ "<A-h>", in_main_window("BufferPrevious"), silent = true, desc = "Previous buffer" },
		{ "<A-l>", in_main_window("BufferNext"), silent = true, desc = "Next buffer" },
		{ "<A-c>", "<Cmd>BufferClose<CR>", silent = true, desc = "Close buffer" },
		{ "<A-p>", "<Cmd>BufferPin<CR>", silent = true, desc = "Pin buffer" },
	},
	opts = {
		sidebar_filetypes = { ["neo-tree"] = { event = "BufWipeout" } },
	},
}
