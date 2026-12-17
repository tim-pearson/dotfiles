local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- The work PC reaches GitHub over SSH only (HTTPS hangs), so plugins and
-- treesitter parsers are cloned with git@github.com:... URLs.
-- Set NVIM_GIT_HTTPS=1 in the environment to use HTTPS instead.
vim.g.git_ssh = vim.env.NVIM_GIT_HTTPS ~= "1"

-- Never let git hang waiting for a username/password prompt nobody can see
-- (that shows up as a black screen on first start behind a proxy/firewall).
vim.env.GIT_TERMINAL_PROMPT = "0"
if vim.g.git_ssh and not vim.env.GIT_SSH_COMMAND then
  -- fail instead of waiting on a hidden passphrase/host-key prompt
  vim.env.GIT_SSH_COMMAND = "ssh -o BatchMode=yes -o ConnectTimeout=15"
end

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = vim.g.git_ssh and "git@github.com:folke/lazy.nvim.git" or "https://github.com/folke/lazy.nvim.git"
  vim.api.nvim_echo({ { "Installing lazy.nvim from " .. lazyrepo .. " (60s timeout)..." } }, true, {})
  vim.cmd("redraw")
  local res = vim
    .system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath }, {
      text = true,
      timeout = 60000,
    })
    :wait()
  if res.code ~= 0 then
    vim.fn.delete(lazypath, "rf") -- don't leave a half-cloned dir behind
    vim.schedule(function()
      vim.api.nvim_echo({
        { "Failed to clone lazy.nvim" .. (res.signal == 15 and " (timed out)" or "") .. ":\n", "ErrorMsg" },
        { (res.stderr or "") .. "\n", "WarningMsg" },
        { "Starting without plugins. Check `ssh -T git@github.com` works (or set NVIM_GIT_HTTPS=1 for HTTPS),\n" },
        { "or copy a lazy/ dir from another machine into " .. vim.fn.stdpath("data") .. "\n" },
      }, true, {})
    end)
    return
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = { { import = "plugins" } },
  defaults = { lazy = false, version = false },
  install = { colorscheme = { "black-metal", "habamax" } },
  -- No background network traffic on the work machine
  git = {
    url_format = vim.g.git_ssh and "git@github.com:%s.git" or "https://github.com/%s.git",
    timeout = 120, -- seconds before a stuck clone is killed
  },
  checker = { enabled = false },
  change_detection = { notify = false },
  rocks = { enabled = false }, -- no luarocks needed
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})
