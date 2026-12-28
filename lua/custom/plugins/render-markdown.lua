-- Render Markdown in the buffer (headings, tables, code blocks, checkboxes)
--  https://github.com/MeanderingProgrammer/render-markdown.nvim
--  Toggle with `:RenderMarkdown toggle`

vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }

local opts = {}

-- The default icons need a Nerd Font. Without one, use plain Unicode symbols.
if not vim.g.have_nerd_font then
  -- Drop the icon in front of every built-in link type (web, github, ...)
  local custom_links = {}
  for name in pairs(require('render-markdown.settings').link.default.custom) do
    custom_links[name] = { icon = '' }
  end

  opts = {
    heading = { icons = { '# ', '## ', '### ', '#### ', '##### ', '###### ' } },
    checkbox = {
      unchecked = { icon = '☐ ' },
      checked = { icon = '☑ ' },
    },
    code = { language_icon = false },
    link = {
      footnote = { icon = '' },
      image = '',
      email = '',
      hyperlink = '',
      wiki = { icon = '' },
      custom = custom_links,
    },
  }
end

require('render-markdown').setup(opts)
