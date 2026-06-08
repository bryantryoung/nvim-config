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

      -- Journal template
      -- vim.api.nvim_create_autocmd('BufNewFile', {
      --   pattern = vim.fn.expand '~/notes/daily/*.norg',
      --   callback = function()
      --     local date = vim.fn.expand '%:t:r'
      --
      --     vim.api.nvim_buf_set_lines(0, 0, -1, false, {
      --       '* ' .. date,
      --       '',
      --       '** Timeblocks',
      --       '',
      --       '*** 08:00 - 09:00 | Morning Planning',
      --       '- Task: ',
      --       '- Notes:',
      --       '  - ',
      --       '- Docs:',
      --       '  - {:$notes/project-docs/example:}',
      --       '',
      --       '*** 09:00 - 11:00 | Focus Block',
      --       '- Task: ',
      --       '- Notes:',
      --       '  - ',
      --       '- Docs:',
      --       '  - {:$notes/project-docs/example:}',
      --       '',
      --       '*** 11:00 - 12:00 | Admin / Review',
      --       '- Task: ',
      --       '- Notes:',
      --       '  - ',
      --       '- Docs:',
      --       '  - {https://example.com}',
      --       '',
      --       '*** 13:00 - 15:00 | Project Work',
      --       '- Task: ',
      --       '- Notes:',
      --       '  - ',
      --       '- Docs:',
      --       '  - {:$notes/project-docs/example:}',
      --       '',
      --       '*** 15:00 - 16:00 | Meetings',
      --       '- Task: ',
      --       '- Notes:',
      --       '  - ',
      --       '- Docs:',
      --       '  - ',
      --       '',
      --       '** Unscheduled Tasks',
      --       '- [ ] ',
      --       '',
      --       '** Daily Notes',
      --       '- ',
      --     })
      --
      --     vim.cmd 'normal! 5G$'
      --   end,
      -- })
    end,
  },
}
