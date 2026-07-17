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
