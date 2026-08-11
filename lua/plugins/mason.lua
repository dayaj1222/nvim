return {
	"mason-org/mason.nvim",
	cmd = "Mason",
	opts = {
		ensure_installed = {
			"ruff",
		},
		ui = {
			icons = {
				package_installed = "✓",
				package_pending = "➜",
				package_uninstalled = "✗",
			},
		},
	},
}
