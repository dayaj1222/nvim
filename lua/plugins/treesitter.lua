return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter.config").setup({
			ensure_installed = {
				"bash",
				"css",
				"html",
				"javascript",
				"json",
				"lua",
				"markdown",
				"markdown_inline",
				"python",
				"rust",
				"tsx",
				"typescript",
				"vim",
				"vimdoc",
				"query",
				"c",
				"cpp",
				"graphql",
				"latex",
				"yaml",
			},
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
