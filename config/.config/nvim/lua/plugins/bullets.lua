return {
  {
    "dkarter/bullets.vim",
    ft = { "markdown" },
    config = function()
      vim.g.bullets_set_mappings = 1
      vim.g.bullets_delete_last_bullet_if_empty = 1
    end,
  },
}
