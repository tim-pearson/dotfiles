-- Treesitter parsers for C/C++ highlighting/indent (and for the <leader>cf/df/cc helpers).
--
-- nvim-treesitter has two branches:
--   main   : what your main config uses. Needs Neovim >= 0.12 AND the `tree-sitter` CLI (>= 0.26.1).
--   master : frozen, but only needs a C compiler. Works on Neovim 0.10/0.11.
--            Over SSH (vim.g.git_ssh) parsers are fetched with git instead of curl.
--   (main downloads parser tarballs over HTTPS with curl, so it won't work over SSH-only.)
-- We pick automatically so this works on an older/locked-down work machine.
local use_main = vim.fn.has("nvim-0.12") == 1 and vim.fn.executable("tree-sitter") == 1

local parsers = {
  "c",
  "cpp",
  "cmake",
  "make",
  "bash",
  "diff",
  "doxygen",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "printf",
  "python",
  "query",
  "regex",
  "vim",
  "vimdoc",
  "yaml",
}

if use_main then
  return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local TS = require("nvim-treesitter")
      TS.setup({})
      local installed = TS.get_installed()
      local missing = vim.tbl_filter(function(p)
        return not vim.tbl_contains(installed, p)
      end, parsers)
      if #missing > 0 then
        TS.install(missing, { summary = true })
      end
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("minimal_treesitter", { clear = true }),
        callback = function(ev)
          if pcall(vim.treesitter.start, ev.buf) then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
          end
        end,
      })
    end,
  }
end

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    if vim.g.git_ssh then
      -- download parser sources with `git clone git@github.com:...` instead of curl over HTTPS
      require("nvim-treesitter.install").prefer_git = true
      for _, cfg in pairs(require("nvim-treesitter.parsers").get_parser_configs()) do
        local url = cfg.install_info and cfg.install_info.url
        if url then
          cfg.install_info.url = url:gsub("^https://github%.com/", "git@github.com:")
        end
      end
    end
    require("nvim-treesitter.configs").setup({
      ensure_installed = parsers,
      highlight = { enable = true },
      indent = { enable = true },
    })
    vim.opt.foldmethod = "expr"
    vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
  end,
}
