return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
  config = function()
    require("render-markdown").setup({
      latex = {
        enabled = true,
        converter = "latex2text",
        inline = true,
        block = true,
        position = "center",
      },
      heading = {
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        position = "overlay",
        width = "full",
      },
      code = {
        sign = true,
        width = "full",
        border = "thin",
      },
    })
  end,
}
