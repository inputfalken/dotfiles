vim.loader.enable()

require('settings')
require('bindings')
require('lsp')

-- Bootstrap lazy.nvim, see https://lazy.folke.io/installation.
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable', -- latest stable release
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error(string.format('Failed to clone lazy.nvim:\n%s', output))
  end
end
vim.opt.rtp:prepend(lazypath)

-- Every file in `lua/plugins/` returns a plugin spec.
require('lazy').setup({
  spec = { { import = 'plugins' } },
  -- No plugin needs luarocks or the remote plugin host.
  rocks = { enabled = false },
  -- Checks for plugin updates in the background; lualine shows the count instead of a notification.
  checker = { enabled = true, notify = false },
  -- Plugins marked `dev` load from a clone next to the repository the config dir links to, e.g. a patched mason.nvim.
  dev = {
    path = vim.fs.dirname(vim.fs.dirname(vim.uv.fs_realpath(vim.fn.stdpath('config')))),
    fallback = true,
  },
  performance = { rtp = { disabled_plugins = { 'rplugin' } } },
})
