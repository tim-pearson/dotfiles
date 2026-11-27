-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- fuzzy find
vim.keymap.del("n", "<leader>ff")
--vim.keymap.del("n", "<leader>/")
-- Rebind to fff.nvim
vim.keymap.set("n", "<leader>ff", function()
  --require("fff").find_files()
  require("fzf-lua").files()
end, { desc = "Open file picker (fff)" })

-- refactor/rename
-- Override the default rename keymap
vim.keymap.set("n", "<leader>r", function()
  return vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { desc = "Rename variable/function" })
end, { expr = true, desc = "Rename variable/function" })

-- diagnostics
vim.keymap.set("n", "<C-k>", vim.diagnostic.open_float, { noremap = true, silent = true })
-- start/end function
vim.keymap.set("x", "qq", "[{", { desc = "Go to start of function" })
vim.keymap.set("x", "zz", "]}", { desc = "Go to end of function" })

--Spectre
vim.keymap.set("n", "<leader>w", '<cmd>lua require("spectre").toggle()<CR>', {
  desc = "Toggle Spectre",
})

local ts_utils = require("config.util.treesitter_utils")

-- Copy current function
vim.keymap.set("n", "<leader>cf", ts_utils.copy_current_function, { desc = "Copy current function" })

-- Copy current file
vim.keymap.set("n", "<leader>cF", ts_utils.copy_current_file, { desc = "Copy current file" })

-- Delete current function
vim.keymap.set("n", "<leader>df", ts_utils.delete_current_function, { desc = "Delete current function" })

-- Comment current function
vim.keymap.set("n", "<leader>cc", ts_utils.comment_current_function, { desc = "Comment current function" })

-- maximaze term size
vim.keymap.set({ "n", "t" }, "<A-t>", function()
  vim.cmd("resize | vertical resize")
end, { desc = "Maximize current window" })

vim.keymap.set("n", "<leader>C", function()
  require("build").build()
end, { desc = "Build interpolator_tests" })

-- vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {
--   desc = "Terminal: enter normal mode",
-- })

vim.keymap.set("n", "<leader>fl", "<cmd>ObsidianFollowLink<cr>", { desc = "Follow Obsian Link" })

-- Aerial
-- Aerial
vim.keymap.set("n", "<leader>at", "<cmd>AerialToggle<CR>", { desc = "Aerial: Toggle" })
vim.keymap.set("n", "<leader>aT", "<cmd>AerialToggle!<CR>", { desc = "Aerial: Toggle (keep cursor)" })

vim.keymap.set("n", "<leader>ao", "<cmd>AerialOpen<CR>", { desc = "Aerial: Open" })
vim.keymap.set("n", "<leader>aO", "<cmd>AerialOpen!<CR>", { desc = "Aerial: Open (keep cursor)" })
vim.keymap.set("n", "<leader>aa", "<cmd>AerialOpenAll<CR>", { desc = "Aerial: Open all" })

vim.keymap.set("n", "<leader>ac", "<cmd>AerialClose<CR>", { desc = "Aerial: Close" })
vim.keymap.set("n", "<leader>aC", "<cmd>AerialCloseAll<CR>", { desc = "Aerial: Close all" })

vim.keymap.set("n", "<leader>an", "<cmd>AerialNext<CR>", { desc = "Aerial: Next symbol" })
vim.keymap.set("n", "<leader>ap", "<cmd>AerialPrev<CR>", { desc = "Aerial: Previous symbol" })
vim.keymap.set("n", "<leader>ag", "<cmd>AerialGo<CR>", { desc = "Aerial: Go to symbol" })

vim.keymap.set("n", "<leader>ai", "<cmd>AerialInfo<CR>", { desc = "Aerial: Debug info" })

vim.keymap.set("n", "<leader>av", "<cmd>AerialNavToggle<CR>", { desc = "Aerial: Toggle nav" })
vim.keymap.set("n", "<leader>aV", "<cmd>AerialNavOpen<CR>", { desc = "Aerial: Open nav" })
vim.keymap.set("n", "<leader>aX", "<cmd>AerialNavClose<CR>", { desc = "Aerial: Close nav" })
