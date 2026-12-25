-- Servers to enable. If lua/james/lsp/servers/<name>.lua exists, it must
-- return a config table that is passed to vim.lsp.config(<name>, ...).
local servers = {
	"lua_ls",
	"pyright",
	"rust_analyzer",
	"gopls",
	"dockerfilels",
	"docker_compose_language_service",
}

for _, name in ipairs(servers) do
	if #vim.api.nvim_get_runtime_file("lua/james/lsp/servers/" .. name .. ".lua", false) > 0 then
		vim.lsp.config(name, require("james.lsp.servers." .. name))
	end
	vim.lsp.enable(name)
end

require("james.lsp.keymaps")
require("james.lsp.autocmds")
