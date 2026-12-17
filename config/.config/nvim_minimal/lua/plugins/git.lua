return {
  -- gutter signs + hunk actions (LazyVim defaults)
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "_" },
        topdelete = { text = "_" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      on_attach = function(buffer)
        local gs = package.loaded.gitsigns
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc, silent = true })
        end
        map("n", "]h", function()
          if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
        end, "Next Hunk")
        map("n", "[h", function()
          if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
        end, "Prev Hunk")
        map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
        map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")
        map({ "n", "x" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
        map({ "n", "x" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
        map("n", "<leader>ghS", gs.stage_buffer, "Stage Buffer")
        map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
        map("n", "<leader>ghR", gs.reset_buffer, "Reset Buffer")
        map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
        map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
        map("n", "<leader>ghB", function() gs.blame() end, "Blame Buffer")
        map("n", "<leader>ghd", gs.diffthis, "Diff This")
        map("n", "<leader>ghD", function() gs.diffthis("~") end, "Diff This ~")
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
      end,
    },
  },

  -- merge conflicts: co / ct / cb / c0, ]x / [x
  {
    "akinsho/git-conflict.nvim",
    lazy = false,
    version = "*",
    config = true,
  },

  -- diffview (your config)
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewFocusFiles", "DiffviewToggleFiles" },
    keys = {
      {
        "<leader>dm",
        function()
          local current_branch = vim.trim(vim.fn.system({ "git", "rev-parse", "--abbrev-ref", "HEAD" }))
          local out = vim.fn.systemlist({ "git", "branch", "--format=%(refname:short)" })
          if vim.v.shell_error ~= 0 then
            vim.notify("Failed to get git branches", vim.log.levels.ERROR)
            return
          end
          local branches = vim.tbl_filter(function(b) return b ~= "" end, vim.tbl_map(vim.trim, out))
          if #branches == 0 then
            vim.notify("No branches found", vim.log.levels.WARN)
            return
          end
          vim.ui.select(branches, {
            prompt = "Select branch to diff against:",
            format_item = function(item)
              return ((item == current_branch) and " ✓ " or "   ") .. item
            end,
          }, function(choice)
            if not choice then
              return
            end
            vim.cmd("DiffviewOpen " .. choice .. " -- %")
            vim.defer_fn(function()
              pcall(function() require("diffview.actions").toggle_files() end)
            end, 50)
          end)
        end,
        desc = "Diff file against branch",
      },
      { "<leader>dq", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
    },
    opts = function()
      local actions = require("diffview.actions")
      return {
        enhanced_diff_hl = true,
        use_icons = true,
        show_help_hints = false,
        watch_index = false,
        view = { default = { layout = "diff2_horizontal" } },
        file_panel = {
          listing_style = "tree",
          tree_options = { flatten_dirs = true, folder_statuses = "only_folded" },
          win_config = { position = "left", width = 32 },
        },
        file_history_panel = { win_config = { position = "bottom", height = 12 } },
        keymaps = {
          disable_defaults = false,
          view = {
            { "n", "q", actions.close, { desc = "Close diffview" } },
            { "n", "<tab>", actions.select_next_entry },
            { "n", "<s-tab>", actions.select_prev_entry },
            { "n", "<leader>b", actions.toggle_files },
            { "n", "g<C-x>", actions.cycle_layout },
            { "n", "gf", actions.goto_file_edit },
            { "n", "]x", actions.next_conflict },
            { "n", "[x", actions.prev_conflict },
          },
          file_panel = {
            { "n", "q", actions.close },
            { "n", "j", actions.next_entry },
            { "n", "k", actions.prev_entry },
            { "n", "<cr>", actions.select_entry },
            { "n", "o", actions.select_entry },
            { "n", "l", actions.select_entry },
            { "n", "h", actions.close_fold },
            { "n", "R", actions.refresh_files },
            { "n", "<leader>b", actions.toggle_files },
            { "n", "gf", actions.goto_file_edit },
            { "n", "g<C-x>", actions.cycle_layout },
          },
        },
      }
    end,
  },
}
