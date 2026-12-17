return {
  -- Snippets: your LuaSnip setup + snippets/cpp.lua
  {
    "L3MON4D3/LuaSnip",
    lazy = false,
    -- Optional: regex transformations in snippets. Needs make + a C compiler; safe to skip.
    -- build = "make install_jsregexp",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      local ls = require("luasnip")

      vim.keymap.set({ "i", "s" }, "<M-l>", function() ls.expand_or_jump() end, { silent = true })
      vim.keymap.set({ "i", "s" }, "<M-h>", function() ls.expand_or_jump() end, { silent = true })

      ls.config.set_config({
        history = true,
        updateevents = "TextChanged,TextChangedI",
        enable_autosnippets = true,
        store_selection_keys = "<Tab>",
      })

      require("luasnip.loaders.from_vscode").lazy_load()
      require("luasnip.loaders.from_lua").lazy_load({
        paths = { vim.fn.stdpath("config") .. "/snippets" },
      })

      vim.keymap.set("n", "<leader>S", function()
        require("luasnip.loaders.from_lua").edit_snippet_files()
      end, { desc = "Edit snippets" })
    end,
  },

  -- Completion: blink.cmp with your keymap ("enter" preset + <C-y>)
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "L3MON4D3/LuaSnip" },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      snippets = { preset = "luasnip" },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        accept = { auto_brackets = { enabled = true } },
        menu = { draw = { treesitter = { "lsp" } } },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        ghost_text = { enabled = false },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      cmdline = {
        enabled = true,
        keymap = {
          preset = "cmdline",
          ["<Right>"] = false,
          ["<Left>"] = false,
        },
        completion = {
          list = { selection = { preselect = false } },
          menu = {
            auto_show = function()
              return vim.fn.getcmdtype() == ":"
            end,
          },
          ghost_text = { enabled = true },
        },
      },
      keymap = {
        preset = "enter",
        ["<C-y>"] = { "select_and_accept" },
        ["<Tab>"] = { "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
      },
      -- Pure-Lua fuzzy matcher: no prebuilt Rust binary downloaded from GitHub, no cargo.
      -- If the work machine can reach GitHub releases, "prefer_rust_with_warning" is faster.
      fuzzy = { implementation = "lua" },
    },
  },
}
