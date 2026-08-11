return {
  "HakonHarnes/img-clip.nvim",
  event = "VeryLazy",
  opts = {
    default = {
      dir_path = "assets",
      embed_image_as_base64 = false,
      prompt_for_name = false,
      drag_and_drop = {
        insert_mode = true,
      },
      file_name = "%Y-%m-%d-%H%M%S",
    },
  },
  keys = {
    { "<leader>p", "<cmd>PasteImage<CR>", desc = "Paste image from clipboard" },
  },
}
