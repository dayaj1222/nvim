return {
	"nvim-java/nvim-java",
	ft = "java",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"mfussenegger/nvim-dap",
	},
	config = function()
		require("java").setup({
			jdk = {
				auto_install = false,
				version = "26",
				path = "/usr/lib/jvm/java-26-openjdk",
			},
		})
		vim.lsp.enable("jdtls")
	end,
}
