return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	event = "VeryLazy",
	opts = {
		ensure_installed = {
			-- Formatters / linters (NOT lsp servers — mason-lspconfig can't install these)
			"stylua",
			"biome",
			"prettier",
			"shfmt",
			"ruff",
			-- Go
			"goimports",
			"gofumpt",
			"gomodifytags",
			-- Docker
			"dockerfmt",
			"hadolint",
		},
		auto_update = false,
		run_on_start = true,
	},
}
