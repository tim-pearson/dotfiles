return {
  "metalelf0/black-metal-theme-neovim",
  lazy = false,
  priority = 1000,
  config = function()
    require("black-metal").setup({ term_colors = false })
    require("black-metal").load()
  end,
}
