return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  lazy = false,
  config = function()
    require('nvim-treesitter').setup()

    local ensure_installed = {
      'bash',
      'c',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
    }

    -- Install missing parsers (async).
    require('nvim-treesitter').install(ensure_installed)

    -- Map parser name -> filetypes, so we can enable features on FileType.
    local filetypes = {}
    for _, lang in ipairs(ensure_installed) do
      local fts = vim.treesitter.language.get_filetypes(lang)
      vim.list_extend(filetypes, fts)
    end

    vim.api.nvim_create_autocmd('FileType', {
      pattern = filetypes,
      callback = function(args)
        -- Highlighting.
        pcall(vim.treesitter.start, args.buf)

        -- Indent (experimental; the disable={'ruby'} from your old config is
        -- handled here by just not enabling it for ruby).
        if vim.bo[args.buf].filetype ~= 'ruby' then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })

    -- Your old `additional_vim_regex_highlighting = { 'ruby' }`: keep Vim's
    -- regex syntax on alongside treesitter for ruby.
    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'ruby',
      callback = function()
        vim.bo.syntax = 'ON'
      end,
    })
  end,
}
