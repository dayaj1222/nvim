-- These settings are merged over the defaults shipped by nvim-lspconfig
local capabilities = vim.lsp.protocol.make_client_capabilities()
vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities(capabilities) })

local function jump_diagnostic(count)
	return function()
		vim.diagnostic.jump({
			count = count,
			on_jump = function(_, bufnr)
				vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
			end,
		})
	end
end

-- Focused float so long rustc output can be scrolled with j/k; q closes it.
local function show_line_diagnostics()
	local _, win = vim.diagnostic.open_float({ border = "rounded" })
	if win then
		vim.api.nvim_set_current_win(win)
		vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = vim.api.nvim_win_get_buf(win), nowait = true, desc = "Close" })
	end
end

local lsp_group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
	group = lsp_group,
	callback = function(event)
		local map = function(keys, func, desc)
			vim.keymap.set("n", keys, func, { buf = event.buf, desc = desc })
		end

		map("K", vim.lsp.buf.hover, "LSP Hover")
		map("<leader>cd", show_line_diagnostics, "Line Diagnostics")
		map("[d", jump_diagnostic(-1), "Previous Diagnostic")
		map("]d", jump_diagnostic(1), "Next Diagnostic")
	end,
})

vim.lsp.config("lua_ls", {
	root_markers = { { ".luarc.json", ".luarc.jsonc" }, ".git" },
	settings = {
		Lua = {
			telemetry = {
				enable = false,
			},
			diagnostics = {
				globals = { "vim", "Snacks", "snacks" },
			},
		},
	},
})

vim.lsp.config("ty", {
	root_markers = {
		"ty.toml",
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		".git",
	},
})

-- RUSTUP_HOME/CARGO_HOME are set globally in init.lua.
vim.lsp.config("rust_analyzer", {
	root_markers = { "Cargo.toml", "rust-project.json", ".git" },
	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = false,
				loadOutDirsFromCheck = true,
			},
			diagnostics = {
				enable = true,
				experimental = {
					enable = false,
				},
			},
			procMacro = {
				enable = true,
				attributes = {
					enable = true,
				},
			},
			inlayHints = {
				typeHints = true,
				parameterHints = true,
				chainingHints = true,
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.config("gopls", {
	root_markers = {
		"go.mod",
		"go.work",
		".git",
	},
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
				shadow = true,
				unusedvariable = true,
				useany = true,
			},
			staticcheck = true,
			gofumpt = true,
			usePlaceholders = true,
			completeUnimported = true,
			matcher = "Fuzzy",
			codelenses = {
				gc_details = false,
				generate = true,
				regenerate_cgo = true,
				run_govulncheck = true,
				test = true,
				tidy = true,
				upgrade_dependency = true,
				vendor = true,
			},
			hints = {
				assignVariableTypes = true,
				compositeLiteralFields = true,
				compositeLiteralTypes = true,
				constantValues = true,
				functionTypeParameters = true,
				parameterNames = true,
				rangeVariableTypes = true,
			},
		},
	},
})

vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--header-insertion=iwyu",
		"--completion-style=detailed",
		"--function-arg-placeholders=true",
		"--fallback-style=llvm",
	},
	root_markers = {
		"compile_commands.json",
		"compile_flags.txt",
		"Makefile",
		".git",
	},
	init_options = {
		usePlaceholders = true,
		completeUnimported = true,
		clangdFileStatus = true,
	},
})

vim.lsp.config("marksman", {
	cmd = { "marksman" },
	filetypes = { "markdown" },
	root_markers = { ".marksman.toml", ".git" },
})
vim.lsp.config("dockerls", {
	root_markers = { "Dockerfile", "dockerfile", ".git" },
})

vim.lsp.config("docker_compose_language_service", {
	root_markers = {
		"docker-compose.yaml",
		"docker-compose.yml",
		"compose.yaml",
		"compose.yml",
		".git",
	},
})

vim.lsp.config("tailwindcss", {
	cmd = { vim.fn.stdpath("data") .. "/mason/bin/tailwindcss-language-server", "--stdio" },
	filetypes = {
		"html",
		"css",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
		"vue",
		"svelte",
		"astro",
		"blade",
		"scss",
		"sass",
		"less",
	},
})

vim.lsp.enable({
	"ty",
	"ts_ls",
	"lua_ls",
	"cssls",
	"html",
	"tailwindcss",
	"rust_analyzer",
	"clangd",
	"bashls",
	"gopls",
	"marksman",
	"dockerls",
	"docker_compose_language_service",
})

-- Inline diagnostics: errors only, first line only, capped at 80 chars, so
-- rustc's multi-line "help:/note:" blocks don't spill across the screen.
-- They are shown in normal mode and hidden while in insert mode.
local virtual_text = {
	severity = { min = vim.diagnostic.severity.ERROR },
	format = function(diagnostic)
		if diagnostic.code == 80001 then
			return "" -- Return empty string instead of nil
		end
		local msg = diagnostic.message:gsub("\n.*", "")
		if #msg > 80 then
			msg = msg:sub(1, 77) .. "..."
		end
		return msg
	end,
}

vim.diagnostic.config({
	virtual_text = virtual_text,
	virtual_lines = false,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
})

-- Hide inline diagnostics while typing; show them again in normal mode.
local vt_group = vim.api.nvim_create_augroup("DiagnosticVirtualTextMode", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
	group = vt_group,
	callback = function()
		vim.diagnostic.config({ virtual_text = false })
	end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
	group = vt_group,
	callback = function()
		vim.diagnostic.config({ virtual_text = virtual_text })
	end,
})
