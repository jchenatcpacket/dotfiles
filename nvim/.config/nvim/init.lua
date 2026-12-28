vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.o.timeoutlen = 2000

vim.filetype.add({
	filename = {
		["docker-compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
	},
	pattern = {
		[".*compose.*%.ya?ml"] = "yaml.docker-compose",
	},
})

require("james.lazy")
require("james.lsp")
require("james.diag")
require("common")
require("keymaps")

-- right click menu: only copy-path items and "Go to Definition"
vim.cmd([[
  aunmenu PopUp
  anoremenu PopUp.Copy\ abs\ Filepath <Cmd>let @+ = expand('%:p')<CR>
  anoremenu PopUp.Copy\ relative\ Filepath <Cmd>let @+ = expand('%:.')<CR>
  anoremenu PopUp.Go\ to\ Definition  <Cmd>lua vim.lsp.buf.definition()<CR>
]])
-- drop Neovim's default handler, which toggles the built-in items we just removed
pcall(vim.api.nvim_del_augroup_by_name, "nvim.popupmenu")
-- grey out "Go to Definition" when the buffer has no LSP attached
vim.api.nvim_create_autocmd("MenuPopup", {
	group = vim.api.nvim_create_augroup("CustomPopupMenu", { clear = true }),
	callback = function()
		local state = vim.lsp.get_clients({ bufnr = 0 })[1] and "enable" or "disable"
		vim.cmd("anoremenu " .. state .. [[ PopUp.Go\ to\ Definition]])
	end,
})

-- open the right click menu from the keyboard
vim.keymap.set("n", "<leader>k", function()
	vim.api.nvim_exec_autocmds("MenuPopup", { pattern = "n" }) -- refresh enabled/disabled items
	vim.cmd("popup PopUp")
end, { desc = "Open right click menu" })
