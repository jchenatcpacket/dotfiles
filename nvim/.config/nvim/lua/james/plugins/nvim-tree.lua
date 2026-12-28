-- VSCode-style file explorer sidebar.
-- oil.nvim stays the directory handler (`nvim .`, `-`), so nvim-tree does not hijack netrw/directories.
return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	cmd = { "NvimTreeToggle", "NvimTreeOpen", "NvimTreeFocus", "NvimTreeFindFile", "NvimTreeClose" },
	keys = {
		{
			"<leader>e",
			function()
				require("nvim-tree.api").tree.find_file({ open = true, focus = true })
			end,
			desc = "Explorer: reveal current file",
		},
	},
	config = function()
		require("nvim-tree").setup({
			-- let oil.nvim keep handling directories
			disable_netrw = false,
			hijack_netrw = false,
			hijack_directories = { enable = false },

			hijack_cursor = true,
			sync_root_with_cwd = true, -- follow :cd / auto-session root changes
			respect_buf_cwd = true,
			update_focused_file = {
				enable = true, -- like explorer.autoReveal
				update_root = { enable = false },
			},

			view = {
				side = "left",
				width = 35,
				preserve_window_proportions = true,
				signcolumn = "no",
			},

			renderer = {
				root_folder_label = function(path)
					return string.upper(vim.fn.fnamemodify(path, ":t"))
				end,
				group_empty = true, -- compact folders (a/b/c)
				highlight_git = "name",
				highlight_diagnostics = "name",
				highlight_opened_files = "name",
				highlight_modified = "name",
				indent_width = 2,
				indent_markers = { enable = true },
				icons = {
					git_placement = "after",
					modified_placement = "after",
					diagnostics_placement = "signcolumn",
					show = {
						file = true,
						folder = true,
						folder_arrow = true,
						git = true,
						modified = true,
						diagnostics = true,
					},
					glyphs = {
						modified = "●",
						folder = {
							arrow_closed = "",
							arrow_open = "",
						},
						git = {
							unstaged = "M",
							staged = "A",
							unmerged = "!",
							renamed = "R",
							untracked = "U",
							deleted = "D",
							ignored = "◌",
						},
					},
				},
			},

			git = {
				enable = true,
				show_on_dirs = true,
				show_on_open_dirs = false,
			},
			diagnostics = {
				enable = true,
				show_on_dirs = true,
				show_on_open_dirs = false,
				icons = { error = " ", warning = " ", info = " ", hint = " " },
			},
			modified = {
				enable = true,
				show_on_dirs = true,
				show_on_open_dirs = false,
			},

			filters = {
				dotfiles = false, -- show hidden files
				git_ignored = false, -- show gitignored files (dimmed), like VSCode
				custom = { "^\\.git$", "^\\.DS_Store$" },
			},

			actions = {
				open_file = {
					quit_on_open = false,
					resize_window = true,
					window_picker = { enable = true },
				},
			},
			trash = { cmd = "gio trash" },
		})
	end,
}
