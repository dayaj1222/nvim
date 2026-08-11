return {
	"mason-org/mason-lspconfig.nvim",
	event = "VeryLazy",
	opts = {
		ensure_installed = {
			"lua_ls",
			"rust_analyzer",
			"biome",
			"ty",
			"ts_ls",
			"stylua",
			"tailwindcss",
			"cssls",
			"html",
			"bashls",
			"clangd",
			"gopls",
			"marksman",
		},
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
	},
}
