-- Core Neovim options

-- ───────────────────────────────
-- General
vim.o.fileencoding = "utf-8"
vim.o.mouse = "a" -- Enable mouse support
vim.o.updatetime = 300 -- Faster completion and CursorHold
vim.o.timeoutlen = 1000 -- Key sequence timeout (time to finish a multi-key mapping like sa/sd/sr)
vim.o.conceallevel = 2

-- ───────────────────────────────
-- UI
vim.o.number = true -- Show line numbers
vim.o.relativenumber = true -- Relative line numbers
vim.o.cursorline = true -- Highlight current line
vim.o.termguicolors = true -- True color support
vim.o.signcolumn = "yes" -- Always show sign column
vim.o.scrolloff = 2 -- Keep 2 lines visible when scrolling
vim.o.sidescrolloff = 8 -- Horizontal scroll buffer

-- ───────────────────────────────
-- Tabs & Indentation
vim.o.expandtab = true -- Use spaces instead of tabs
vim.o.shiftwidth = 4 -- Shift 4 spaces when indenting
vim.o.tabstop = 4 -- A tab equals 4 spaces
vim.o.softtabstop = 4
vim.o.smartindent = true -- Auto-indent new lines

-- ───────────────────────────────
-- Search
vim.o.ignorecase = true -- Case insensitive search
vim.o.smartcase = true -- Case-sensitive if capital letters

-- ───────────────────────────────
-- Backup & Undo
vim.o.writebackup = false
vim.o.swapfile = false
vim.o.undofile = true -- Persistent undo
vim.o.undodir = vim.fn.stdpath("data") .. "/undo"
-- Neovim won't write undo files if the dir doesn't exist (silent failure)
vim.fn.mkdir(vim.o.undodir, "p")

-- ───────────────────────────────
-- Splits
vim.o.splitright = true -- Vertical splits to the right
vim.o.splitbelow = true -- Horizontal splits below

-- ───────────────────────────────
-- Misc
vim.o.showmode = false -- Disable mode since statusline shows it
vim.o.completeopt = "menu,menuone,noselect"
vim.o.wildmode = "longest:full,full"
