return {
  -- mini.nvim: icons (also stands in for nvim-web-devicons), text objects, autopairs
  {
    "nvim-mini/mini.nvim",
    lazy = false,
    priority = 900,
    config = function()
      require("mini.icons").setup()
      MiniIcons.mock_nvim_web_devicons()
      require("mini.ai").setup({ n_lines = 500 })
      require("mini.pairs").setup({
        modes = { insert = true, command = false, terminal = false },
      })
    end,
  },

  -- which-key: shows pending keymaps
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      spec = {
        { "<leader>c", group = "code" },
        { "<leader>f", group = "file/find" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>q", group = "quit" },
        { "<leader>s", group = "search" },
        { "<leader>u", group = "ui" },
        { "<leader>x", group = "diagnostics/quickfix" },
        { "<leader>d", group = "diff/delete" },
        { "[", group = "prev" },
        { "]", group = "next" },
        { "g", group = "goto" },
      },
    },
    keys = {
      { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer Keymaps (which-key)" },
    },
  },

  -- statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = { theme = "auto", globalstatus = true, disabled_filetypes = { statusline = { "snacks_dashboard" } } },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = { "diagnostics", { "filename", path = 1 } },
        lualine_x = { "diff", "lsp_status", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- trouble: diagnostics / quickfix lists (build.lua refreshes it after a build)
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>cs", "<cmd>Trouble symbols toggle<cr>", desc = "Symbols (Trouble)" },
      { "<leader>cS", "<cmd>Trouble lsp toggle<cr>", desc = "LSP references/definitions/... (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
    },
  },

  -- spectre: project-wide search & replace (<leader>w, mapped in config/keymaps.lua).
  -- Needs rg and sed on $PATH.
  {
    "nvim-pack/nvim-spectre",
    cmd = "Spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- oil: file explorer (your config)
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-mini/mini.nvim" },
    keys = {
      {
        "<leader>fo",
        function()
          local results_dir = os.getenv("RESULTS_DIR") or "results"
          require("oil").open_float(results_dir, {
            preview = { horizontal = true },
          })
        end,
        desc = "Browse $RESULTS_DIR (Oil)",
      },
      {
        "<Leader>e",
        function()
          require("oil").open_float(nil, { preview = { horizontal = true } })
        end,
        desc = "Toggle oil",
      },
    },
    config = function()
      local function parse_output(proc)
        local result = proc:wait()
        local ret = {}
        if result.code == 0 then
          for line in vim.gsplit(result.stdout, "\n", { plain = true, trimempty = true }) do
            ret[line:gsub("/$", "")] = true
          end
        end
        return ret
      end

      -- git status cache: hide gitignored files and untracked dotfiles
      local function new_git_status()
        return setmetatable({}, {
          __index = function(self, key)
            local ignore_proc = vim.system(
              { "git", "ls-files", "--ignored", "--exclude-standard", "--others", "--directory" },
              { cwd = key, text = true }
            )
            local tracked_proc = vim.system({ "git", "ls-tree", "HEAD", "--name-only" }, { cwd = key, text = true })
            local ret = { ignored = parse_output(ignore_proc), tracked = parse_output(tracked_proc) }
            rawset(self, key, ret)
            return ret
          end,
        })
      end
      local git_status = new_git_status()

      local refresh = require("oil.actions").refresh
      local orig_refresh = refresh.callback
      refresh.callback = function(...)
        git_status = new_git_status()
        orig_refresh(...)
      end

      require("oil").setup({
        default_file_explorer = true,
        columns = { "icon" },
        buf_options = { buflisted = false, bufhidden = "hide" },
        win_options = {
          wrap = false,
          signcolumn = "no",
          cursorcolumn = false,
          foldcolumn = "0",
          spell = false,
          list = false,
          conceallevel = 3,
          concealcursor = "nvic",
        },
        delete_to_trash = false,
        skip_confirm_for_simple_edits = true,
        prompt_save_on_select_new_entry = true,
        cleanup_delay_ms = 2000,
        lsp_file_methods = { enabled = true, timeout_ms = 1000, autosave_changes = false },
        constrain_cursor = "editable",
        watch_for_changes = false,
        keymaps = {
          ["g?"] = { "actions.show_help", mode = "n" },
          ["<CR>"] = "actions.select",
          ["<C-s>"] = { "actions.select", opts = { vertical = true } },
          ["<C-t>"] = { "actions.select", opts = { tab = true } },
          ["<C-p>"] = "actions.preview",
          ["<C-c>"] = { "actions.close", mode = "n" },
          ["<C-r>"] = "actions.refresh",
          ["q"] = { "actions.close", mode = "n" },
          ["<C-l>"] = { "actions.select", mode = "n" },
          ["<C-h>"] = { "actions.parent", mode = "n" },
          ["L"] = { "actions.select", mode = "n" },
          ["H"] = { "actions.parent", mode = "n" },
          ["-"] = { "actions.parent", mode = "n" },
          ["_"] = { "actions.open_cwd", mode = "n" },
          ["`"] = { "actions.cd", mode = "n" },
          ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
          ["gs"] = { "actions.change_sort", mode = "n" },
          ["gx"] = "actions.open_external",
          ["<Leader>e"] = { "actions.close", mode = "n" },
          ["<Leader>."] = { "actions.toggle_hidden", mode = "n" },
          ["<Leader>h"] = { "actions.toggle_hidden", mode = "n" },
          ["<Leader>or"] = { "actions.toggle_trash", mode = "n" },
        },
        use_default_keymaps = true,
        view_options = {
          show_hidden = false,
          is_hidden_file = function(name, bufnr)
            local dir = require("oil").get_current_dir(bufnr)
            local is_dotfile = vim.startswith(name, ".")
            if not dir then
              return is_dotfile
            end
            if is_dotfile then
              return not git_status[dir].tracked[name]
            end
            return git_status[dir].ignored[name]
          end,
          natural_order = "fast",
          case_insensitive = false,
          sort = { { "type", "asc" }, { "name", "asc" } },
        },
        float = { padding = 2, max_width = 0, max_height = 0, border = "rounded", preview_split = "right" },
        preview_win = { update_on_cursor_moved = true, preview_method = "fast_scratch" },
        confirmation = { border = "rounded" },
        progress = { border = "rounded", minimized_border = "none" },
        keymaps_help = { border = "rounded" },
      })
    end,
  },
}
