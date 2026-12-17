-- Options (mirrors the LazyVim defaults you were used to, plus your overrides)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Format on save via the LSP (clangd uses clang-format / .clang-format).
-- Toggle at runtime with <leader>uf. Set to false if work code must not be reformatted.
vim.g.autoformat = true

-- Terminal colours from your theme.lua
vim.g.terminal_color_4 = "#5f87ff"
vim.g.terminal_color_6 = "#5fafaf"
vim.g.terminal_color_2 = "#87af5f"
vim.g.terminal_color_3 = "#d7af5f"

local opt = vim.opt
opt.autowrite = true
opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"
opt.completeopt = "menu,menuone,noselect"
opt.conceallevel = 2
opt.confirm = true
opt.cursorline = true
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.shiftround = true
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "nosplit"
opt.grepprg = "rg --vimgrep"
opt.grepformat = "%f:%l:%c:%m"
opt.laststatus = 3
opt.list = true
opt.mouse = "a"
opt.number = true
opt.relativenumber = false -- your override
opt.pumheight = 10
opt.scrolloff = 4
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.showmode = false
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.termguicolors = true
opt.timeoutlen = 300
opt.updatetime = 200
opt.undofile = true
opt.undolevels = 10000
opt.virtualedit = "block"
opt.wildmode = "longest:full,full"
opt.winminwidth = 5
opt.wrap = false
opt.foldlevel = 99
opt.foldmethod = "indent"
opt.foldtext = ""
opt.fillchars = { foldopen = "▾", foldclose = "▸", fold = " ", foldsep = " ", diff = "╱", eob = " " }
opt.shortmess:append({ W = true, I = true, c = true, C = true })

-- Same shell as before (falls back to the default if zsh isn't installed at work)
if vim.fn.executable("zsh") == 1 then
  opt.shell = "zsh"
end
