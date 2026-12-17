-- nvim_minimal: a slimmed-down, C++-focused Neovim config.
-- No AI plugins, no Mason, no LazyVim distro. Tools (clangd, rg, ...) come from the system.
--
-- Use it side by side with the main config:   NVIM_APPNAME=nvim_minimal nvim
-- or copy/stow it to ~/.config/nvim on the work machine.

require("config.options")
require("config.lazy")
require("config.autocmds")
require("config.keymaps")
require("build")
