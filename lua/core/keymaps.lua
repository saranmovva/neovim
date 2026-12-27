local map = vim.keymap.set

-- Window navigation (works from neo-tree, aerial, etc.)
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Same from terminal buffers (Claude Code, :terminal) without hitting <Esc> first
map("t", "<C-h>", [[<C-\><C-n><C-w>h]], { desc = "Go to left window" })
map("t", "<C-j>", [[<C-\><C-n><C-w>j]], { desc = "Go to lower window" })
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Go to upper window" })
map("t", "<C-l>", [[<C-\><C-n><C-w>l]], { desc = "Go to right window" })

-- Resize width: <C-w> then h (narrower) / l (wider). Keep tapping h/l; any other key exits.
local function resize(key)
	while key == "h" or key == "l" do
		vim.cmd("vertical resize " .. (key == "h" and "-5" or "+5"))
		vim.cmd("redraw")
		key = vim.fn.getcharstr()
	end
	if key ~= "\27" then vim.api.nvim_feedkeys(key, "m", false) end
end
for _, key in ipairs({ "h", "l" }) do
	map("n", "<C-w>" .. key, function() resize(key) end, { desc = "Resize window width" })
	map("n", "<C-w><C-" .. key .. ">", function() resize(key) end, { desc = "Resize window width" })
end

-- Diagnostics
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- Editing
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })
map("x", "p", [["_dP]], { desc = "Paste without overwriting register" })

-- Keep the cursor centered when scrolling / searching
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next match (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous match (centered)" })
