return {
	"nvim-mini/mini.nvim",
	event = "VeryLazy",
	version = false,
	keys = {
		{ "<leader>e", function() require("mini.files").open() end, desc = "File Explorer" },
		{ "<leader>uo", function() MiniDiff.toggle_overlay() end, desc = "Toggle diff overlay" },
		{ "<leader>Ss", function() MiniSessions.write(MiniSessions.config.file) end, desc = "Save local session" },
		{ "<leader>Sl", function() MiniSessions.read(MiniSessions.config.file) end, desc = "Load local session" },
		{ "<leader>Sd", function() MiniSessions.delete() end, desc = "Delete session" },
		{
			"f",
			function()
				MiniJump2d.start(vim.tbl_deep_extend("force", MiniJump2d.builtin_opts.single_character, { allowed_lines = { cursor_before = false } }))
			end,
			mode = { "n", "x", "o" },
			desc = "Jump forward to character",
		},
		{
			"F",
			function()
				MiniJump2d.start(vim.tbl_deep_extend("force", MiniJump2d.builtin_opts.single_character, { allowed_lines = { cursor_after = false } }))
			end,
			mode = { "n", "x", "o" },
			desc = "Jump backward to character",
		},
		{
			"<leader>j",
			function() MiniJump2d.start(MiniJump2d.builtin_opts.single_character) end,
			mode = { "n", "x", "o" },
			desc = "Jump to character",
		},
		{
			"<leader>w",
			function() MiniJump2d.start(MiniJump2d.builtin_opts.word_start) end,
			mode = { "n", "x", "o" },
			desc = "Jump to word start",
		},
	},
	config = function()
		require("mini.ai").setup()
		require("mini.pairs").setup()
		require("mini.align").setup()
		require("mini.surround").setup()
		require("mini.move").setup()
		require("mini.icons").setup()
		require("mini.diff").setup()
		require("mini.sessions").setup()
		require("mini.statusline").setup()
		require("mini.tabline").setup()

		-- `ty` advertises an invalid empty-brace file-operation glob (`**/*.{}`).
		-- Disable MiniFiles' optional LSP file-operation hooks so creating,
		-- renaming, and deleting files remains reliable.
		require("mini.files").setup({ options = { lsp_timeout = 0 } })
		require("mini.jump2d").setup({ mappings = { start_jumping = "" } })

		-- Key clues (replaces which-key)
		local clue = require("mini.clue")
		clue.setup({
			triggers = {
				{ mode = "n", keys = "<Leader>" },
				{ mode = "x", keys = "<Leader>" },
				{ mode = "n", keys = "[" },
				{ mode = "n", keys = "]" },
				{ mode = "n", keys = "g" },
				{ mode = "x", keys = "g" },
				{ mode = "n", keys = "'" },
				{ mode = "n", keys = "`" },
				{ mode = "x", keys = "'" },
				{ mode = "x", keys = "`" },
				{ mode = "n", keys = '"' },
				{ mode = "x", keys = '"' },
				{ mode = "i", keys = "<C-r>" },
				{ mode = "c", keys = "<C-r>" },
				{ mode = "n", keys = "<C-w>" },
				{ mode = "n", keys = "z" },
				{ mode = "x", keys = "z" },
			},
			clues = {
				clue.gen_clues.builtin_completion(),
				clue.gen_clues.g(),
				clue.gen_clues.marks(),
				clue.gen_clues.registers(),
				clue.gen_clues.windows(),
				clue.gen_clues.z(),
				clue.gen_clues.square_brackets(),
			},
			window = { delay = 1000 },
		})
	end,
}
