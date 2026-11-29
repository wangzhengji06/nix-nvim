-- <leader> and <localleader> are expanded when mappings are defined.
vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"

-- Core options (Lua-native)
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.swapfile = false
vim.opt.number = true -- global default for all windows
vim.opt.relativenumber = true
vim.opt.background = "dark"
vim.opt.termguicolors = true -- better colors in terminals
vim.opt.clipboard = "unnamedplus"

-- Keymaps
local map = vim.keymap.set
map("n", "<leader><leader>x", "<cmd>source %<CR>")
map("n", "<leader>x", ":.lua<CR>")
map("v", "<leader>x", ":lua<CR>")
map("n", "<leader>/", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search" })

-- Quality of Life
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking the text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Oil
vim.keymap.set("n", "-", "<cmd>Oil<CR>")

-- Clipboard
vim.g.clipboard = {
	name = "win32yank",
	copy = {
		["+"] = "win32yank.exe -i --crlf",
		["*"] = "win32yank.exe -i --crlf",
	},
	paste = {
		["+"] = "win32yank.exe -o --lf",
		["*"] = "win32yank.exe -o --lf",
	},
	cache_enabled = 0,
}

-- Import dependency
require("config.lazy")
