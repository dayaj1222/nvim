vim.g.mapleader = " "
vim.g.maplocalleader = "//"

-- Exit insert more
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Window navigation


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

-- Copilot Chat keymaps
local copilot_keymaps = {
	{ { "n", "v" }, "<leader>cc", ":CopilotChat ", " Copilot Chat" },
	{ { "n", "v" }, "<leader>co", ":CopilotChatOpen<CR>", " Open Copilot Chat" },
	{ "n", "<leader>cx", ":CopilotChatClose<CR>", " Close Copilot Chat" },
	{ "n", "<leader>ct", ":CopilotChatToggle<CR>", " Toggle Copilot Chat" },
	{ "n", "<leader>cs", ":CopilotChatStop<CR>", " Stop Copilot Chat output" },
	{ "n", "<leader>cr", ":CopilotChatReset<CR>", " Reset Copilot Chat window" },
	{ "n", "<leader>cp", ":CopilotChatPrompts<CR>", " View Copilot Chat prompts" },
	{ "n", "<leader>cm", ":CopilotChatModels<CR>", " View Copilot Chat models" },
	{ "n", "<leader>cv", ":CopilotChatSave ", " Save Copilot Chat history" },
	{ "n", "<leader>cl", ":CopilotChatLoad ", " Load Copilot Chat history" },
}

for _, map in ipairs(copilot_keymaps) do
	vim.keymap.set(map[1], map[2], map[3], { desc = map[4] })
end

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

-- Markview checkbox toggle
vim.keymap.set("n", "<leader>tc", "<cmd>Checkbox toggle<CR>", { desc = "Toggle checkbox" })
