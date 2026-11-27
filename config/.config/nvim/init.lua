-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.autocmds")
require("build")
vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand("~/texpresso/build")
vim.env.TEXPRESSO_TECTONIC = vim.fn.expand("~/.local/bin/tectonic")
-- vim.g.texpresso_use_json = 1
-- vim.g.texpresso_use_lines = 1 -- force line-based mode
--
--

require("aerial").setup({
  -- optionally use on_attach to set keymaps when aerial has attached to a buffer
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
    vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
  end,
})
-- You probably also want to set a keymap to toggle aerial
