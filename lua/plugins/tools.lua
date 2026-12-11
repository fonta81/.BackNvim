return {
  -- NOTE: symbols
  {
    "hedyhli/outline.nvim",
    lazy = true,
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle outline" },
    },
    opts = {},
  },
  -- NOTE: hidden files
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        hidden = true,
      },
    },
  },
}
