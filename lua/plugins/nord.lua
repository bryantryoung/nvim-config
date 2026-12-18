require('nord').setup {
  on_highlights = function(highlights)
    require('config.org-colors').extend(highlights)
  end,
}
