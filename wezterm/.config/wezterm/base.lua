local wezterm = require("wezterm")

local M = {}

M.is_windows = wezterm.target_triple:find("windows") ~= nil
M.is_macos = wezterm.target_triple:find("darwin") ~= nil

local function apply_macos(config)
	config.default_prog = { "/opt/homebrew/bin/fish", "-l" }
end

local function apply_windows(config)
	config.wsl_domains = {
		{
			name = "WSL:Ubuntu",
			distribution = "Ubuntu",
			default_cwd = "~",
			default_prog = { "/home/linuxbrew/.linuxbrew/bin/fish", "-l" },
		},
	}
	config.default_domain = "WSL:Ubuntu"
end

function M.apply_to_config(config)
	config.automatically_reload_config = true
	config.window_close_confirmation = "AlwaysPrompt"

	-- don't forward the click that focuses a pane/window to the program inside; otherwise Neovim
	-- (mouse=nva) sees it as a click/drag and can drop into visual mode
	config.swallow_mouse_click_on_pane_focus = true
	config.swallow_mouse_click_on_window_focus = true

	if M.is_macos then
		apply_macos(config)
	elseif M.is_windows then
		apply_windows(config)
	end
end

return M
