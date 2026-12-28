-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

-- neo-tree uses Nerd Font glyphs for folders and git status even when `vim.g.have_nerd_font` is false.
-- Without a Nerd Font, use plain Unicode instead, with git status as letters like VS Code.
local default_component_configs = nil
if not vim.g.have_nerd_font then
  default_component_configs = {
    icon = {
      folder_closed = '▸',
      folder_open = '▾',
      folder_empty = '▹',
      folder_empty_open = '▿',
      default = ' ', -- no file icons; keep names aligned with folders
    },
    git_status = {
      symbols = {
        added = 'A',
        deleted = 'D',
        modified = 'M',
        renamed = 'R',
        untracked = 'U',
        ignored = '',
        unstaged = '', -- almost always shown together with M, so hide it
        staged = 'S',
        conflict = '!',
      },
    },
  }
end

require('neo-tree').setup {
  default_component_configs = default_component_configs,
  window = {
    mappings = {
      ['<space>'] = 'none', -- 트리 안에서도 <Space> 를 leader 로 쓰도록 기본 toggle_node 해제
    },
  },
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
        ['Z'] = 'expand_all_nodes', -- 전체 폴더 펼치기
        ['C'] = 'close_all_subnodes', -- 커서 아래 폴더만 모두 접기
      },
    },
  },
}
