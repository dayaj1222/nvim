return {
	"neovim/nvim-lspconfig",
	-- Native `lsp/` configurations must be available before the first buffer is
	-- read; event-loading here can miss that initial buffer.
	lazy = false,
	cmd = { "LspInfo", "LspInstall", "LspUninstall" },
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"saghen/blink.cmp",
	},
	config = function()
		require("core.lsp")
	end,
}
