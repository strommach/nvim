-- oil.nvim: edit your filesystem like a normal buffer.
-- Create/delete/rename/move files by editing text, then `:w` to apply.
-- https://github.com/stevearc/oil.nvim

vim.pack.add { 'https://github.com/stevearc/oil.nvim' }

require('oil').setup {
  default_file_explorer = true,
  columns = { 'icon' },
  view_options = { show_hidden = true },
  keymaps = {
    ['g?'] = 'actions.show_help',
    ['gd'] = 'actions.preview',
    ['<C-c>'] = 'actions.close',
    ['<C-r>'] = 'actions.refresh',
  },
}

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory (oil)' })
vim.keymap.set('n', '<leader>e', '<CMD>Oil<CR>', { desc = '[E]xplorer (oil)' })
