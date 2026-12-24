-- Folders open in the built-in directory browser instead of netrw
vim.g.loaded_netrwPlugin = 1

-- rustup proxies (cargo, rustfmt, rust-analyzer) need RUSTUP_HOME/CARGO_HOME.
-- nvim started outside fish (Hyprland keybind, yazi) doesn't have them, so set
-- them here so every child process (LSP, conform, :!cargo) inherits them.
do
	local xdg_data = vim.env.XDG_DATA_HOME or (vim.env.HOME .. "/.local/share")
	vim.env.RUSTUP_HOME = vim.env.RUSTUP_HOME or (xdg_data .. "/rustup")
	vim.env.CARGO_HOME = vim.env.CARGO_HOME or (xdg_data .. "/cargo")
end

-- Core
require("core.options")
require("core.keymaps")
require("core.autocmd")
require("core.notes")
-- Plugins
require("core.lazy")

local ok, matugen = pcall(require, "matugen")
if ok then
	matugen.setup()
end
