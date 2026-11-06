vim.g.mapleader = " "
vim.g.maplocalleader = "//"

-- Exit insert more
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Buffer navigation (buffers, not tabpages)
vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Prev buffer" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>bo", "<cmd>%bd|e#|bd#<CR>", { desc = "Close other buffers" })

vim.keymap.set("n", "<leader>o", "<cmd>b#<CR>", { desc = "󰮲 Switch to alternate buffer" })

-- Run current file (single-file scripts; use terminal for projects)
local runners = {
	python = "python3 %",
	lua = "lua %",
	sh = "bash %",
	js = "node %",
	ts = "npx tsx %",
	java = "java %",
	c = "gcc % -o /tmp/a.out && /tmp/a.out",
	cpp = "g++ % -o /tmp/a.out && /tmp/a.out",
	go = "go run %",
	rust = "rustc % -o /tmp/a.out && /tmp/a.out",
	html = "xdg-open %",
}
local function run_current_file()
	vim.cmd("write")
	local cmd = runners[vim.bo.filetype]
	if not cmd then
		vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
		return
	end
	-- Run in a real terminal buffer so interactive programs
	-- (stdin, prompts) work — `:!` can't do that.
	vim.cmd("term " .. cmd)
end

-- Only map <leader>r in buffers whose filetype has a runner
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		if runners[vim.bo[args.buf].filetype] then
			vim.keymap.set("n", "<leader>r", run_current_file, {
				buffer = args.buf,
				desc = "󰐊 Run current file",
			})
		end
	end,
})

-- Apply to already-open buffers on config load
for _, buf in ipairs(vim.api.nvim_list_bufs()) do
	if runners[vim.bo[buf].filetype] then
		vim.keymap.set("n", "<leader>r", run_current_file, {
			buffer = buf,
			desc = "󰐊 Run current file",
		})
	end
end

-- Delete without yanking
vim.keymap.set("v", "x", '"_d', { desc = "Delete without yanking" })

-- Mini files
vim.keymap.set("n", "<leader>e", function()
	require("mini.files").open()
end, { desc = "󰙅 File Explorer" })

vim.keymap.set({ "n", "x", "o" }, "f", function()
	MiniJump2d.start(vim.tbl_deep_extend("force", MiniJump2d.builtin_opts.single_character, {
		allowed_lines = { cursor_before = false },
	}))
end, { desc = "󰔄 Jump forward to character" })
vim.keymap.set({ "n", "x", "o" }, "F", function()
	MiniJump2d.start(vim.tbl_deep_extend("force", MiniJump2d.builtin_opts.single_character, {
		allowed_lines = { cursor_after = false },
	}))
end, { desc = "󰔄 Jump backward to character" })

-- Local sessions (per-project, saved as Session.vim in project root)
vim.keymap.set("n", "<leader>Ss", function()
	MiniSessions.write(MiniSessions.config.file)
end, { desc = "󰉋 Save local session" })
vim.keymap.set("n", "<leader>Sl", function()
	MiniSessions.read(MiniSessions.config.file)
end, { desc = "󰉋 Load local session" })
vim.keymap.set("n", "<leader>Sd", function()
	MiniSessions.delete()
end, { desc = "󰉋 Delete session" })

-- Mini diff overlay
vim.keymap.set("n", "<leader>uo", function()
	MiniDiff.toggle_overlay()
end, { desc = "󰨰 Toggle diff overlay" })

-- Mini jump2d
vim.keymap.set({ "n", "x", "o" }, "<leader>j", function()
	MiniJump2d.start(MiniJump2d.builtin_opts.single_character)
end, { desc = "󰔄 Jump to character" })
vim.keymap.set({ "n", "x", "o" }, "<leader>w", function()
	MiniJump2d.start(MiniJump2d.builtin_opts.word_start)
end, { desc = "󰔄 Jump to word start" })

local function toggle_markdown_checkbox(first_line, last_line)
	if vim.bo.filetype ~= "markdown" then
		vim.notify("Checkboxes can only be toggled in Markdown files", vim.log.levels.WARN)
		return
	end

	local lines = vim.api.nvim_buf_get_lines(0, first_line - 1, last_line, false)
	local found_checkbox = false
	for index, line in ipairs(lines) do
		local updated, count = line:gsub("%[([ xX%-])%]", function(state)
			return state:lower() == "x" and "[ ]" or "[x]"
		end, 1)
		if count > 0 then
			lines[index] = updated
			found_checkbox = true
		end
	end

	if found_checkbox then
		vim.api.nvim_buf_set_lines(0, first_line - 1, last_line, false, lines)
	else
		vim.notify("No Markdown checkbox found", vim.log.levels.WARN)
	end
end

vim.keymap.set("n", "<leader>tc", function()
	local line = vim.api.nvim_win_get_cursor(0)[1]
	toggle_markdown_checkbox(line, line)
end, { desc = "Toggle Markdown checkbox" })

vim.keymap.set("x", "<leader>tc", function()
	local first_line = vim.fn.line("<")
	local last_line = vim.fn.line(">")
	toggle_markdown_checkbox(first_line, last_line)
end, { desc = "Toggle Markdown checkboxes" })
