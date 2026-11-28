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
  'python',
  'query',
  'typescript',
  'vim',
  'vimdoc',
}

require('nvim-treesitter').install(ensure_installed)

local filetypes = {}
for _, lang in ipairs(ensure_installed) do
  local fts = vim.treesitter.language.get_filetypes(lang)
  vim.list_extend(filetypes, fts)
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = filetypes,
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
    if vim.bo[args.buf].filetype ~= 'ruby' then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'ruby',
  callback = function()
    vim.bo.syntax = 'ON'
  end,
})
