-- LSP, installers and formatters. Server configs live in core/lsp.lua.
return {
	{
		"neovim/nvim-lspconfig",
		-- Native `lsp/` configurations must exist before the first buffer is read.
		lazy = false,
		dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
		config = function()
			require("core.lsp")
		end,
	},
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		opts = {
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		event = "VeryLazy",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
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
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		opts = {
			-- Formatters / linters (NOT lsp servers — mason-lspconfig can't install these)
			ensure_installed = {
				"stylua",
				"biome",
				"prettier",
				"shfmt",
				"ruff",
				"goimports",
				"gofumpt",
				"gomodifytags",
				"dockerfmt",
				"hadolint",
			},
			auto_update = false,
			run_on_start = true,
		},
	},
}
