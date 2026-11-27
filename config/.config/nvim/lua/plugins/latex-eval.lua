return {
  "tim-pearson/latex-eval.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  ft = { "tex", "markdown" },

  config = function()
    require("latex-eval").setup({
      keymaps = {
        enabled = true,
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "tex", "markdown" },
      callback = function()
        require("which-key").add({
          { "<leader>b", group = "LatexEval" },
        })
      end,
    })
  end,
}
