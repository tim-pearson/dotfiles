-- Keymaps: the LazyVim defaults you relied on + every custom map from your main config
-- that still applies here (Python/LaTeX/markdown/AI maps dropped).
-- Plugin-specific maps (pickers, oil, git, diffview, ...) live in their plugin specs.
local map = vim.keymap.set

----------------------------------------------------------------------
-- LazyVim defaults
----------------------------------------------------------------------
-- better up/down on wrapped lines
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- window navigation (<C-k> is your diagnostic float, see below)
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- resize windows
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- move lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete Buffer" })
map("n", "<leader>bo", function() Snacks.bufdelete.other() end, { desc = "Delete Other Buffers" })
map("n", "<leader>bD", "<cmd>:bd<cr>", { desc = "Delete Buffer and Window" })

-- clear search with <esc>
map({ "i", "n", "s" }, "<esc>", function()
  vim.cmd("noh")
  return "<esc>"
end, { expr = true, desc = "Escape and Clear hlsearch" })

-- saner n/N
map("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
map({ "x", "o" }, "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
map({ "x", "o" }, "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })

-- undo break-points
map("i", ",", ",<c-g>u")
map("i", ".", ".<c-g>u")
map("i", ";", ";<c-g>u")

-- save
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- new file / lazy / quit
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
map("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })

-- location / quickfix
map("n", "<leader>xl", function()
  local ok, err = pcall(vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 and vim.cmd.lclose or vim.cmd.lopen)
  if not ok and err then vim.notify(err, vim.log.levels.ERROR) end
end, { desc = "Location List" })
map("n", "<leader>xq", function()
  local ok, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
  if not ok and err then vim.notify(err, vim.log.levels.ERROR) end
end, { desc = "Quickfix List" })
map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })

-- diagnostics
local function diagnostic_goto(next, severity)
  return function()
    vim.diagnostic.jump({
      count = (next and 1 or -1) * vim.v.count1,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    })
  end
end
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- toggles
map("n", "<leader>uf", function()
  vim.g.autoformat = not vim.g.autoformat
  vim.notify("Autoformat " .. (vim.g.autoformat and "enabled" or "disabled"))
end, { desc = "Toggle Auto Format (Global)" })
map("n", "<leader>uF", function()
  vim.b.autoformat = vim.b.autoformat == false
  vim.notify("Autoformat (buffer) " .. (vim.b.autoformat and "enabled" or "disabled"))
end, { desc = "Toggle Auto Format (Buffer)" })
map("n", "<leader>us", "<cmd>setlocal spell!<cr>", { desc = "Toggle Spelling" })
map("n", "<leader>uw", "<cmd>setlocal wrap!<cr>", { desc = "Toggle Wrap" })
map("n", "<leader>ul", "<cmd>setlocal number!<cr>", { desc = "Toggle Line Numbers" })
map("n", "<leader>uL", "<cmd>setlocal relativenumber!<cr>", { desc = "Toggle Relative Numbers" })
map("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle Diagnostics" })
map("n", "<leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle Inlay Hints" })

-- windows / splits (<leader>w is Spectre, so only the split shortcuts are kept)
map("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>|", "<C-W>v", { desc = "Split Window Right", remap = true })

-- terminal: leave terminal mode with double <esc>
map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Enter Normal Mode" })

-- inspect treesitter / highlight under cursor
map("n", "<leader>ui", vim.show_pos, { desc = "Inspect Pos" })

----------------------------------------------------------------------
-- LSP (LazyVim's LSP keymaps + yours), set when a server attaches
----------------------------------------------------------------------
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("minimal_lsp_keys", { clear = true }),
  callback = function(ev)
    local function bmap(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc, silent = true })
    end
    bmap("n", "gd", function() Snacks.picker.lsp_definitions() end, "Goto Definition")
    bmap("n", "gr", function() Snacks.picker.lsp_references() end, "References")
    bmap("n", "gI", function() Snacks.picker.lsp_implementations() end, "Goto Implementation")
    bmap("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Goto T[y]pe Definition")
    bmap("n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
    bmap("n", "K", vim.lsp.buf.hover, "Hover")
    bmap("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
    bmap("i", "<c-k>", vim.lsp.buf.signature_help, "Signature Help")
    bmap({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
    bmap("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
    bmap("n", "<leader>r", vim.lsp.buf.rename, "Rename variable/function") -- yours
    bmap("n", "<leader>cl", "<cmd>checkhealth vim.lsp<cr>", "Lsp Info")
    bmap("n", "<leader>ss", function() Snacks.picker.lsp_symbols() end, "LSP Symbols")
    bmap("n", "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, "LSP Workspace Symbols")
    bmap("n", "]]", function() Snacks.words.jump(vim.v.count1) end, "Next Reference")
    bmap("n", "[[", function() Snacks.words.jump(-vim.v.count1) end, "Prev Reference")

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client.name == "clangd" then
      bmap("n", "<leader><Tab>", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch Source/Header (C/C++)")
      bmap("n", "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch Source/Header (C/C++)")
    end
  end,
})

----------------------------------------------------------------------
-- Your custom keymaps (from lua/config/keymaps.lua)
----------------------------------------------------------------------
-- diagnostics float
map("n", "<C-k>", vim.diagnostic.open_float, { noremap = true, silent = true, desc = "Line Diagnostics" })

-- start/end of function (visual)
map("x", "qq", "[{", { desc = "Go to start of function" })
map("x", "zz", "]}", { desc = "Go to end of function" })

-- Spectre
map("n", "<leader>w", function() require("spectre").toggle() end, { desc = "Toggle Spectre" })

-- Treesitter helpers
local ts_utils = require("config.util.treesitter_utils")
map("n", "<leader>cf", ts_utils.copy_current_function, { desc = "Copy current function" })
map("n", "<leader>cF", ts_utils.copy_current_file, { desc = "Copy current file" })
map("n", "<leader>df", ts_utils.delete_current_function, { desc = "Delete current function" })
map("n", "<leader>cc", ts_utils.comment_current_function, { desc = "Comment current function" })

-- maximize window (works from terminal too)
map({ "n", "t" }, "<A-t>", function() vim.cmd("resize | vertical resize") end, { desc = "Maximize current window" })

-- build (lua/build.lua)
map("n", "<leader>b", function() require("build").build() end, { desc = "Build (make -C build)" })

-- comment toggle (was vim-commentary; now Neovim's built-in gc)
map("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment" })
map("v", "<leader>/", "gc", { remap = true, desc = "Toggle comment" })
