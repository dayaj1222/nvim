return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_format", "ruff_fix" },
			javascript = { "biome" },
			typescript = { "biome" },
			javascriptreact = { "biome" },
			typescriptreact = { "biome" },
			json = { "biome" },
			html = { "prettier" },
			css = { "biome" },
			rust = { "rustfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
		bash = { "shfmt" },
		sh = { "shfmt" },
		zsh = { "shfmt" },
		ksh = { "shfmt" },
		go = { "goimports", "gofumpt" },
		dockerfile = { "dockerfmt" },
		},
		format_on_save = {
			timeout_ms = 2000,
			-- Use an LSP formatter only when no configured external formatter
			-- applies. `lsp_fallback` is not a current Conform option.
			lsp_format = "fallback",
		},
	},
}
