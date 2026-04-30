return {
  {
    'nvim-neorg/neorg',
    version = '*',
    lazy = false,
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-neorg/tree-sitter-norg',
    },
    config = function()
      require('neorg').setup {
        load = {
          ['core.defaults'] = {},
          ['core.concealer'] = {},
          ['core.dirman'] = {
            config = {
              workspaces = {
                notes = '~/notes',
              },
              default_workspace = 'notes',
            },
          },
          ['core.completion'] = {
            config = {
              engine = 'nvim-cmp',
            },
          },
          ['core.journal'] = {
            config = {
              workspace = 'notes',
              journal_folder = 'daily',
            },
          },
        },
      }
    end,
  },
}
