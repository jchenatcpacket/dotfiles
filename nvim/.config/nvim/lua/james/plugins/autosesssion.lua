return {
	"rmagatti/auto-session",
	lazy = false,
	config = function()
		require("auto-session").setup({
			git_use_branch_name = true,
			git_auto_restore_on_branch_change = true,
			-- don't persist the nvim-tree sidebar into sessions
			pre_save_cmds = {
				function()
					if package.loaded["nvim-tree"] then
						require("nvim-tree.api").tree.close_in_all_tabs()
					end
				end,
			},
			suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
			session_lens = {
				picker = "fzf",
			},
		})

		vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

		vim.keymap.set("n", "<leader>a", "<cmd>AutoSession search<CR>", { desc = "auto session search" })
	end,
}
