return {
	"OXY2DEV/markview.nvim",
	-- Markview's own docs recommend eager loading after the colourscheme.
	lazy = false,
	priority = 50,
	dependencies = {
		"RRethy/base16-nvim",
		"saghen/blink.cmp",
	},
	config = function()
		require("markview").setup({
			preview = {
				-- Reuse the icon set already provided by mini.nvim.
				icon_provider = "mini",
				-- Match the old renderer: preview Markdown, not every supported
				-- markup-like filetype.
				filetypes = { "markdown" },
				-- Above this size Markview renders only the visible area.
				max_buf_lines = 1000,
			},
		})
	end,
	keys = {
		{ "<leader>tm", "<cmd>Markview Toggle<CR>", desc = "Toggle Markdown preview" },
		{ "<leader>tM", "<cmd>Markview splitToggle<CR>", desc = "Toggle Markdown split view" },
	},
}
