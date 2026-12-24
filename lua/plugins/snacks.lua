local function pick(source, opts)
	return function()
		Snacks.picker[source](opts)
	end
end

-- Delete the current buffer; show the dashboard when no real buffers remain.
local function delete_buffer()
	local real_buffers = vim.tbl_filter(function(buf)
		return buf.name ~= "" or buf.changed == 1
	end, vim.fn.getbufinfo({ buflisted = 1 }))

	Snacks.bufdelete()
	if #real_buffers <= 1 then
		vim.schedule(function()
			Snacks.dashboard()
		end)
	end
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },
		image = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				keys = {
					{ key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ key = "n", desc = "New File", action = ":ene | startinsert" },
					{
						key = "g",
						desc = "Find Text",
						action = ":lua Snacks.dashboard.pick('live_grep')",
					},
					{
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
					},
					{
						key = "p",
						desc = "Find Project",
						action = ":lua Snacks.dashboard.pick('projects')",
					},
					{ key = "s", desc = "Restore Session", section = "session" },
					{
						key = "l",
						desc = "Lazy",
						action = ":Lazy",
						enabled = package.loaded.lazy ~= nil,
					},
					{ key = "q", desc = "Quit", action = ":qa" },
				},
				header = [[
                                                                             
               ████ ██████           █████      ██                     
              ███████████             █████                             
              █████████ ███████████████████ ███   ███████████   
             █████████  ███    █████████████ █████ ██████████████   
            █████████ ██████████ █████████ █████ █████ ████ █████   
          ███████████ ███    ███ █████████ █████ █████ ████ █████  
         ██████  █████████████████████ ████ █████ █████ ████ ██████ 
      ]],
			},
			sections = {
				{ section = "header" },
				{
					section = "keys",
					indent = 1,
					padding = 1,
				},
				{ section = "recent_files", title = "Recent Files", indent = 3, padding = 2 },
				{ section = "startup" },
			},
		},
		indent = { enabled = true },
		input = { enabled = true },
		notifier = {
			enabled = true,
			timeout = 2000,
		},

		picker = {
			enabled = true,
			hidden = true,
			ignored = true,

			sources = {

				smart = {
					hidden = true,
					ignored = false,
				},

				files = {
					hidden = true,
					ignored = false,
				},
				grep = {
					hidden = true,
					ignored = false,
				},
			},
		},

		quickfile = { enabled = true },

		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
	},

	keys = {
		-- File & Buffer Navigation
		{
			"<leader><space>",
			pick("smart"),
			desc = "Smart Find Files",
		},
		{
			"<leader>ff",
			pick("files"),
			desc = "Find Files",
		},
		{
			"<leader>fc",
			pick("files", { cwd = vim.fn.stdpath("config") }),
			desc = "Find Config File",
		},
		{
			"<leader>fg",
			pick("git_files"),
			desc = "Find Git Files",
		},
		{
			"<leader>fr",
			pick("recent"),
			desc = "Recent Files",
		},
		{
			"<leader>fb",
			pick("buffers"),
			desc = "Buffers",
		},
		{
			"<leader>fp",
			pick("projects"),
			desc = "Projects",
		},

		-- Git
		{
			"<leader>gs",
			pick("git_status"),
			desc = "Git Status",
		},
		{
			"<leader>gd",
			pick("git_diff"),
			desc = "Git Diff",
		},
		{
			"<leader>gb",
			pick("git_branches"),
			desc = "Git Branches",
		},
		{
			"<leader>gf",
			pick("git_log_file"),
			desc = "Git Log File",
		},
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},

		-- Search
		{
			"<leader>/",
			pick("grep"),
			desc = "Grep",
		},
		{
			"<leader>sw",
			pick("grep_word"),
			desc = "Search Word",
			mode = { "n", "x" },
		},

		{
			"<leader>si",
			pick("icons"),
			desc = "Icons",
		},
		-- LSP
		{
			"gd",
			pick("lsp_definitions"),
			desc = "Goto Definition",
		},
		{
			"gr",
			pick("lsp_references"),
			nowait = true,
			desc = "References",
		},
		{
			"gI",
			pick("lsp_implementations"),
			desc = "Goto Implementation",
		},
		{
			"<leader>ss",
			pick("lsp_symbols"),
			desc = "LSP Symbols",
		},

		-- Utilities
		{
			"<leader>n",
			pick("notifications"),
			desc = "Notification History",
		},
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
		},
		{
			"<leader>Z",
			function()
				Snacks.zen.zoom()
			end,
			desc = "Toggle Zoom",
		},
		{
			"<leader>.",
			function()
				Snacks.scratch()
			end,
			desc = "Toggle Scratch Buffer",
		},
		{ "<leader>bd", delete_buffer, desc = "Delete buffer" },
	},

	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				_G.dd = function(...)
					Snacks.debug.inspect(...)
				end
				_G.bt = function()
					Snacks.debug.backtrace()
				end

				vim._print = function(_, ...)
					dd(...)
				end

				Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
				Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
				Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
				Snacks.toggle.diagnostics():map("<leader>ud")
				Snacks.toggle.line_number():map("<leader>ul")
				Snacks.toggle
					.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
					:map("<leader>uc")
				Snacks.toggle.treesitter():map("<leader>uT")
				Snacks.toggle
					.option("background", { off = "light", on = "dark", name = "Dark Background" })
					:map("<leader>ub")
				Snacks.toggle.inlay_hints():map("<leader>uh")
				Snacks.toggle.indent():map("<leader>ug")
				Snacks.toggle.dim():map("<leader>uD")
			end,
		})
	end,
}
