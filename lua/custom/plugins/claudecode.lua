-- Claude Code IDE integration (same protocol as the VS Code / JetBrains extensions)
--  https://github.com/coder/claudecode.nvim
--  Workflow: open nvim in the project (or worktree) folder, then `:ClaudeCode`.
--  In Ghostty on macOS, Claude opens in a native Ghostty split beside Neovim.

vim.pack.add { 'https://github.com/coder/claudecode.nvim' }

require('claudecode').setup {
  terminal = {
    provider = 'auto', -- ghostty pane when available, otherwise a Neovim terminal
    split_side = 'right',
  },
}

local map = function(mode, keys, cmd, desc) vim.keymap.set(mode, keys, cmd, { desc = desc }) end

map('n', '<leader>ac', '<cmd>ClaudeCode<cr>', 'Toggle [C]laude')
map('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', '[F]ocus Claude')
map('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>', '[R]esume Claude')
map('n', '<leader>aC', '<cmd>ClaudeCode --continue<cr>', '[C]ontinue Claude')
map('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', 'Select Claude [M]odel')
map('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', 'Add current [B]uffer')
map('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>', '[S]end selection to Claude')
map('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', '[A]ccept diff')
map('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', '[D]eny diff')

-- In neo-tree, <leader>as adds the file under the cursor
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'neo-tree',
  group = vim.api.nvim_create_augroup('custom-claudecode-tree', { clear = true }),
  callback = function(args) vim.keymap.set('n', '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', { buffer = args.buf, desc = 'Add file to Claude' }) end,
})

pcall(function() require('which-key').add { { '<leader>a', group = '[A]I / Claude Code' } } end)
