return {
	"Bekaboo/dropbar.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		-- filetypes that should never get a winbar (carried over from lualine)
		local excluded_ft = {
			snacks_terminal = true,
			snacks_layout_box = true,
			opencode = true,
			opencode_output = true,
			trouble = true,
			["neo-tree"] = true,
			NvimTree = true,
			["grug-far"] = true,
			["grug-far-history"] = true,
			["grug-far-help"] = true,
			Outline = true,
		}
		local default_enable = require("dropbar.configs").opts.bar.enable

		require("dropbar").setup({
			bar = {
				enable = function(buf, win, info)
					if excluded_ft[vim.bo[buf].filetype] then
						return false
					end
					return default_enable(buf, win, info)
				end,
			},
		})

		local dropbar_api = require("dropbar.api")
		vim.keymap.set("n", "<leader>;", dropbar_api.pick, { desc = "Pick symbols in winbar" })
		vim.keymap.set("n", "[;", dropbar_api.goto_context_start, { desc = "Go to start of current context" })
		vim.keymap.set("n", "];", dropbar_api.select_next_context, { desc = "Select next context" })
	end,
}
