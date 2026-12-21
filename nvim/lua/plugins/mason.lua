return {
  -- Server definitions (`lsp/*.lua`) that mason-lspconfig enables; must be on the runtimepath before mason-lspconfig loads.
  { 'neovim/nvim-lspconfig' },
  {
    'mason-org/mason-lspconfig.nvim',
    event = 'VeryLazy',
    dependencies = {
      -- Upstream leaves a package broken when an update hits files Windows locked for a running server.
      { 'mason-org/mason.nvim', dev = true, opts = {} },
    },
    opts = {
      -- roslyn.nvim runs the Roslyn server instead of nvim-lspconfig's roslyn_ls, and conform runs stylua.
      automatic_enable = { exclude = { 'roslyn_ls', 'stylua' } },
    },
  },
  {
    -- Installs every Mason package, language servers by their nvim-lspconfig names.
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    event = 'VeryLazy',
    dependencies = { 'mason-org/mason.nvim', 'mason-org/mason-lspconfig.nvim' },
    opts = {
      ensure_installed = {
        'roslyn_ls',
        'lua_ls',
        'powershell_es',
        'vtsls',
        'eslint',
        'cssls',
        'jsonls',
        'yamlls',
        'lemminx',
        'netcoredbg',
        'stylua',
        'prettier',
        'biome',
      },
    },
    -- The plugin installs from a VimEnter autocmd, which has already fired when VeryLazy loads it.
    config = function(_, opts)
      local installer = require('mason-tool-installer')
      installer.setup(opts)
      installer.run_on_start()
    end,
  },
  -- JSON and YAML schemas by file name (appsettings.json, package.json, Azure Pipelines, ...), see after/lsp/.
  { 'b0o/SchemaStore.nvim', lazy = true },
  {
    -- Neovim API completion and type checking for lua_ls when editing this config.
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {},
  },
}
