local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
-- Never let git hang waiting for a username/password prompt nobody can see
-- (that shows up as a black screen on first start behind a proxy/firewall).
vim.env.GIT_TERMINAL_PROMPT = "0"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  vim.api.nvim_echo({ { "Installing lazy.nvim from " .. lazyrepo .. " (60s timeout)..." } }, true, {})
  vim.cmd("redraw")
  local res = vim
    .system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath }, {
      text = true,
      timeout = 60000,
      env = { GIT_TERMINAL_PROMPT = "0" },
    })
    :wait()
  if res.code ~= 0 then
    vim.fn.delete(lazypath, "rf") -- don't leave a half-cloned dir behind
    vim.schedule(function()
      vim.api.nvim_echo({
        { "Failed to clone lazy.nvim" .. (res.signal == 15 and " (timed out)" or "") .. ":\n", "ErrorMsg" },
        { (res.stderr or "") .. "\n", "WarningMsg" },
        { "Starting without plugins. Check git can reach github.com (proxy: https_proxy / git config http.proxy),\n" },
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
  checker = { enabled = false },
  change_detection = { notify = false },
  rocks = { enabled = false }, -- no luarocks needed
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})
