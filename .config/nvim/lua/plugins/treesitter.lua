-- lua/plugins/treesitter.lua
return {
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  config = function()
    local configs = require('nvim-treesitter.configs')

    configs.setup({
      -- A list of parser names, or "all"
      -- The 'ensure_installed' option will automatically install these parsers
      ensure_installed = { 'lua', 'vim', 'vimdoc', 'query', 'c', 'python' },

      -- Install parsers synchronously (blocks UI until installed)
      sync_install = false,

      -- Automatically install missing parsers when entering buffer
      -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
      auto_install = true,

      highlight = {
        enable = true, -- Enable syntax highlighting
      },
      indent = {
        enable = true, -- Enable better indentation
      },
    })
  end,
}
