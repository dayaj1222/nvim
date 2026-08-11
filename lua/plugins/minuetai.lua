return {
	{
		"milanglacier/minuet-ai.nvim",
		config = function()
			require("minuet").setup({
				-- FIM (fill-in-the-middle) — the provider the docs specify for
				-- qwen2.5-coder via Ollama (uses /v1/completions, not chat)
				provider = "openai_fim_compatible",
				-- docs: 1 for local models to save compute
				n_completions = 1,
				-- docs: start at 512 for local models, expand only if compute allows
				context_window = 1024,
				context_ratio = 0.75,
				request_timeout = 4,
				throttle = 1500,
				debounce = 600,

				virtualtext = {
					-- empty = no auto-trigger; invoke manually with <A-]> / <A-[>
					auto_trigger_ft = {},
					keymap = {
						accept = "<S-CR>",
						accept_line = "<A-l>",
						accept_n_lines = "<A-n>",
						next = "<A-]>",
						prev = "<A-[>",
						dismiss = "<A-e>",
					},
				},

				provider_options = {
					openai_fim_compatible = {
						api_key = "TERM",
						end_point = "http://localhost:11434/v1/completions",
						model = "qwen2.5-coder:1.5b-base",
						name = "Ollama GPU",
						optional = {
							max_tokens = 256,
							stop = { "\n\n" },
							top_p = 0.9,
						},
					},
				},
			})
		end,
	},
}
