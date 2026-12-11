return {
  -- NOTE: add theme everforest
  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.everforest_transparent_background = 2
    end,
  },
  -- NOTE: use theme:
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest",
    },
  },
}
