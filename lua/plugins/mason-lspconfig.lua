return {
	"mason-org/mason-lspconfig.nvim",
	event = "VeryLazy",
	opts = {
	ensure_installed = {
		"lua_ls",
		"rust_analyzer",
		"ty",
		"ts_ls",
		"tailwindcss",
		"cssls",
		"html",
		"bashls",
		"clangd",
		"gopls",
		"dockerls",
		"docker_compose_language_service",
		"marksman",
	},
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
	},
}
