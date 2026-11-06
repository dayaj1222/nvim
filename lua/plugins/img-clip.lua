return {
  "HakonHarnes/img-clip.nvim",
  event = "VeryLazy",
  opts = {
    default = {
      dir_path = "assets",
      embed_image_as_base64 = false,
      prompt_for_name = false,
      drag_and_drop = {
        -- Must be false: when enabled, img-clip hijacks vim.paste
        -- (every Ctrl-Shift-V terminal paste) and warns
        -- "Content is not an image." on plain text. Image pasting
        -- via <leader>P / :PasteImage still works.
        enabled = false,
        insert_mode = true,
      },
      file_name = "%Y-%m-%d-%H%M%S",
    },
  },
  keys = {
    -- <leader>P: always try image paste (shows error if no image)
    { "<leader>P", "<cmd>PasteImage<CR>", desc = "Paste image from clipboard" },
    -- <leader>p: smart paste — image if clipboard has one, else normal text paste
    {
      "<leader>p",
      function()
        local ok = require("img-clip").paste_image({ verbose = false })
        if not ok then
          -- fallback to normal paste (preserves register / system clipboard)
          vim.cmd('normal! "+p')
        end
      end,
      desc = "Smart paste (image or text)",
    },
  },
}
