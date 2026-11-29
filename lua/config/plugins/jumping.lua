return {
	{
		"folke/flash.nvim",
		config = function()
			local flash = require("flash")
			flash.setup()

			local map = vim.keymap.set
			map({ "n", "x", "o" }, "s", flash.jump, { desc = "Flash jump" })
			map({ "n", "x", "o" }, "S", flash.treesitter, { desc = "Flash Treesitter" })
			map("o", "r", flash.remote, { desc = "Remote Flash" })
			map({ "o", "x" }, "R", flash.treesitter_search, { desc = "Flash Treesitter search" })
			map("c", "<C-s>", flash.toggle, { desc = "Toggle Flash search" })
		end,
	},
	{ "mawkler/refjump.nvim", opts = {} },
}
