require('org').setup {
  org_directory = '~/org',
  agenda_files = { '~/org/**/*.org' },
  default_notes_file = '~/org/refile.org',
  ui = {
    indent_mode = true,
    hide_leading_starts = true,
  },
}
