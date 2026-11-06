return {
	"echasnovski/mini.nvim",
	event = "VeryLazy",
	version = false,
	config = function()
		-- Enable the mini modules you want
		require("mini.ai").setup()
		require("mini.pairs").setup()
		require("mini.align").setup()
		require("mini.surround").setup()
		-- `ty` advertises an invalid empty-brace file-operation glob (`**/*.{}`).
		-- Disable MiniFiles' optional LSP file-operation hooks so creating,
		-- renaming, and deleting files remains reliable.
		require("mini.files").setup({
			options = { lsp_timeout = 0 },
		})
		require("mini.move").setup()
		require("mini.icons").setup()
		require("mini.diff").setup()
		require("mini.jump2d").setup({ mappings = { start_jumping = "" } })
		require("mini.sessions").setup()

		require("mini.statusline").setup()
		require("mini.tabline").setup()
	end,
}
