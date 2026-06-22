vim.pack.add {
  { src = 'https://github.com/mason-org/mason.nvim' },
  { src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
  { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
}

require('mason').setup()

require('mason-tool-installer').setup {
  ensure_installed = {
    'clangd',
    'typescript-language-server',
    'ocaml-lsp',
    'lua-language-server',
    'stylua',
  },
}

require('mason-lspconfig').setup {
  automatic_enable = false,
}
