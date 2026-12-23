return {
  -- NOTE: hidden files and ignored
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        hidden = true,
        ignored = true,
      },
    },
  },
  {
    "stevearc/aerial.nvim",
    opts = {
      layout = {
        max_width = { 80, 0.4 },
      },
    },
  },
}
