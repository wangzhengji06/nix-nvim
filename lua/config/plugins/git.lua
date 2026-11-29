return {
	"lewis6991/gitsigns.nvim",
	opts = {
		on_attach = function(bufnr)
			local gitsigns = require("gitsigns")
			local function map(mode, keys, action, desc)
				vim.keymap.set(mode, keys, action, { buffer = bufnr, desc = desc })
			end

			local function map_hunk_motion(keys, direction, desc)
				map("n", keys, function()
					if vim.wo.diff then
						vim.cmd.normal({ vim.v.count1 .. keys, bang = true })
					else
						gitsigns.nav_hunk(direction)
					end
				end, desc)
			end
			map_hunk_motion("]c", "next", "Next Git hunk")
			map_hunk_motion("[c", "prev", "Previous Git hunk")

			map("n", "<leader>hs", gitsigns.stage_hunk, "Stage hunk")
			map("n", "<leader>hr", gitsigns.reset_hunk, "Reset hunk")
			map("v", "<leader>hs", function()
				gitsigns.stage_hunk({ vim.fn.line("v"), vim.fn.line(".") })
			end, "Stage selected lines")
			map("v", "<leader>hr", function()
				gitsigns.reset_hunk({ vim.fn.line("v"), vim.fn.line(".") })
			end, "Reset selected lines")

			map("n", "<leader>hS", gitsigns.stage_buffer, "Stage buffer")
			map("n", "<leader>hR", gitsigns.reset_buffer, "Reset buffer")
			map("n", "<leader>hp", gitsigns.preview_hunk, "Preview hunk")
			map("n", "<leader>hi", gitsigns.preview_hunk_inline, "Preview hunk inline")
			map("n", "<leader>hb", function()
				gitsigns.blame_line({ full = true })
			end, "Blame line")
			map("n", "<leader>hd", gitsigns.diffthis, "Diff against index")
			map("n", "<leader>hD", function()
				gitsigns.diffthis("~")
			end, "Diff against HEAD~")
			map("n", "<leader>hq", gitsigns.setqflist, "List buffer hunks")
			map("n", "<leader>hQ", function()
				gitsigns.setqflist("all")
			end, "List repository hunks")

			map("n", "<leader>tb", gitsigns.toggle_current_line_blame, "Toggle line blame")
			map("n", "<leader>tw", gitsigns.toggle_word_diff, "Toggle word diff")
			map({ "o", "x" }, "ih", gitsigns.select_hunk, "Select Git hunk")
		end,
	},
}
