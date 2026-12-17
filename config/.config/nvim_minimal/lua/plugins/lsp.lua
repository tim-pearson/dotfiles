-- clangd via Neovim's built-in LSP client (0.11+ vim.lsp.config API).
-- nvim-lspconfig only supplies the default server definitions (lsp/clangd.lua),
-- which also define :LspClangdSwitchSourceHeader. clangd itself must be on $PATH.
return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = { "saghen/blink.cmp" },
    config = function()
      vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        virtual_text = { spacing = 4, source = "if_many", prefix = "●" },
        float = { border = "rounded", source = true },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN] = "W",
            [vim.diagnostic.severity.HINT] = "H",
            [vim.diagnostic.severity.INFO] = "I",
          },
        },
      })

      -- completion capabilities for every server
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          -- "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          -- "--fallback-style=llvm",
          "--inlay-hints=false",
          "--compile-commands-dir=build",
        },
        root_markers = {
          ".clangd",
          "compile_commands.json",
          "compile_flags.txt",
          "configure.ac",
          "configure.in",
          "config.h.in",
          "Makefile",
          "meson.build",
          "meson_options.txt",
          "build.ninja",
          ".git",
        },
        capabilities = {
          offsetEncoding = { "utf-16" },
        },
        init_options = {
          usePlaceholders = true,
          completeUnimported = true,
          clangdFileStatus = true,
        },
      })

      if vim.fn.executable("clangd") == 1 then
        vim.lsp.enable("clangd")
      else
        vim.notify("clangd not found on $PATH: C/C++ LSP disabled", vim.log.levels.WARN)
      end
    end,
  },

  -- extra clangd commands: :ClangdAST, :ClangdTypeHierarchy, :ClangdSymbolInfo, :ClangdMemoryUsage
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp", "objc", "objcpp", "cuda" },
    opts = {
      inlay_hints = {
        inline = false,
      },
      ast = {
        role_icons = {
          type = "\u{EB63}",
          declaration = "\u{EA8C}",
          expression = "\u{EA71}",
          specifier = "\u{EB86}",
          statement = "\u{EA86}",
          ["template argument"] = "\u{EA92}",
        },
        kind_icons = {
          Compound = "\u{EA8B}",
          Recovery = "\u{EA87}",
          TranslationUnit = "\u{EAE9}",
          PackExpansion = "\u{EA7C}",
          TemplateTypeParm = "\u{EA92}",
          TemplateTemplateParm = "\u{EA92}",
          TemplateParamObject = "\u{EA92}",
        },
      },
    },
  },
}
