-- snacks.nvim: picker (replaces telescope/fzf-lua/fff), notifier, terminal, bufdelete, lsp words.
-- Pure Lua; the picker shells out to rg (and fd if present, else find/rg --files).

-- Project root: LSP/clangd markers or git, else cwd (stand-in for LazyVim.root()).
local function root()
  return vim.fs.root(0, { "compile_commands.json", ".clangd", ".git" }) or (vim.uv or vim.loop).cwd()
end

local function pick(source, opts)
  return function()
    Snacks.picker[source](vim.tbl_extend("force", { cwd = root() }, opts or {}))
  end
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    notifier = { enabled = true },
    input = { enabled = true },
    indent = { enabled = true },
    words = { enabled = true },
    quickfile = { enabled = true },
    terminal = { enabled = true },
    picker = {
      enabled = true,
      win = {
        input = {
          keys = {
            ["<a-c>"] = { "toggle_cwd", mode = { "n", "i" } },
          },
        },
      },
      actions = {
        ---@param p snacks.Picker
        toggle_cwd = function(p)
          local r = vim.fs.normalize(root())
          local cwd = vim.fs.normalize((vim.uv or vim.loop).cwd() or ".")
          p:set_cwd(p:cwd() == r and cwd or r)
          p:find()
        end,
      },
    },
  },
  keys = {
    -- your snacks.lua maps
    { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader>ff", pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>fF", function() Snacks.picker.files() end, desc = "Find Files (cwd)" },
    { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
    { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (hunks)" },
    { "<leader>gD", function() Snacks.picker.git_diff({ base = "origin", group = true }) end, desc = "Git Diff (origin)" },
    { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
    { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
    -- GitHub pickers need the `gh` CLI (probably unavailable at work; harmless if missing)
    { "<leader>gi", function() Snacks.picker.gh_issue() end, desc = "GitHub Issues (open)" },
    { "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, desc = "GitHub Issues (all)" },
    { "<leader>gp", function() Snacks.picker.gh_pr() end, desc = "GitHub Pull Requests (open)" },
    { "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, desc = "GitHub Pull Requests (all)" },

    -- your telescope.lua maps, now on the snacks picker
    { "<leader>fq", function() Snacks.picker.qflist() end, desc = "Find quickfix" },
    { "<leader>fc", function() Snacks.picker.grep({ search = "<<<<<<<", regex = false }) end, desc = "Find merge conflict" },
    { "<leader>ft", function() Snacks.picker.grep({ search = "TODO", regex = false }) end, desc = "Find TODOs" },
    { "<leader>fa", function() Snacks.picker.files({ hidden = true, ignored = true }) end, desc = "Find all" },
    { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Find keys" },
    { "<leader>fw", pick("grep"), desc = "Find in files" },
    { "<leader>fm", function() Snacks.picker.man() end, desc = "Man page" },

    -- LazyVim default picker maps
    { "<leader><space>", pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fg", function() Snacks.picker.git_files() end, desc = "Find Files (git-files)" },
    { "<leader>sg", pick("grep"), desc = "Grep (Root Dir)" },
    { "<leader>sG", function() Snacks.picker.grep() end, desc = "Grep (cwd)" },
    { "<leader>sw", pick("grep_word"), desc = "Visual selection or word (Root Dir)", mode = { "n", "x" } },
    { "<leader>sk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
    { "<leader>sh", function() Snacks.picker.help() end, desc = "Help Pages" },
    { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
    { "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
    { '<leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
    { "<leader>sm", function() Snacks.picker.marks() end, desc = "Marks" },
    { "<leader>sj", function() Snacks.picker.jumps() end, desc = "Jumps" },
    { "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
    { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
    { "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },

    -- git (LazyVim defaults). <leader>gg needs the lazygit binary.
    { "<leader>gg", function() Snacks.lazygit({ cwd = root() }) end, desc = "Lazygit (Root Dir)" },
    { "<leader>gl", function() Snacks.picker.git_log({ cwd = root() }) end, desc = "Git Log" },
    { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Current File History" },
    { "<leader>gb", function() Snacks.git.blame_line() end, desc = "Git Blame Line" },
    { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse (open)", mode = { "n", "x" } },

    -- terminals: <M-i> was your toggleterm "BASE" float; <C-/> is the LazyVim default
    { "<M-i>", function() Snacks.terminal.toggle(nil, { win = { position = "float" } }) end, mode = { "n", "t" }, desc = "Toggle terminal (float)" },
    { "<c-/>", function() Snacks.terminal(nil, { cwd = root() }) end, mode = { "n", "t" }, desc = "Terminal (Root Dir)" },
    { "<c-_>", function() Snacks.terminal(nil, { cwd = root() }) end, mode = { "n", "t" }, desc = "which_key_ignore" },
  },
}
