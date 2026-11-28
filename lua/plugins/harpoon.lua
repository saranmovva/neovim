return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function() require("harpoon"):setup() end,
	keys = function()
		local h = function() return require("harpoon") end
		local keys = {
			{ "<leader>ha", function() h():list():add() end, desc = "Harpoon add file" },
			{ "<leader>hh", function() h().ui:toggle_quick_menu(h():list()) end, desc = "Harpoon menu" },
		}
		for i = 1, 4 do
			keys[#keys + 1] = { "<A-" .. i .. ">", function() h():list():select(i) end, desc = "Harpoon file " .. i }
		end
		return keys
	end,
}
