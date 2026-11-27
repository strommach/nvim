-- nvim-treesitter-textobjects: syntax-aware textobjects, moves, and swaps.
-- Uses the `main` branch to match nvim-treesitter (`main` branch).
-- https://github.com/nvim-treesitter/nvim-treesitter-textobjects

vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects', version = 'main' } }

require('nvim-treesitter-textobjects').setup {
  select = {
    lookahead = true,
    selection_modes = {
      ['@parameter.outer'] = 'v',
      ['@function.outer'] = 'V',
      ['@class.outer'] = '<c-v>',
    },
    include_surrounding_whitespace = false,
  },
  move = {
    set_jumps = true,
  },
}

local select = require 'nvim-treesitter-textobjects.select'
local move = require 'nvim-treesitter-textobjects.move'
local swap = require 'nvim-treesitter-textobjects.swap'

-- Select textobjects
local select_maps = {
  ['af'] = { '@function.outer', 'Select outer function' },
  ['if'] = { '@function.inner', 'Select inner function' },
  ['ac'] = { '@class.outer', 'Select outer class' },
  ['ic'] = { '@class.inner', 'Select inner class' },
  ['ap'] = { '@parameter.outer', 'Select outer parameter' },
  ['ip'] = { '@parameter.inner', 'Select inner parameter' },
  ['al'] = { '@loop.outer', 'Select outer loop' },
  ['il'] = { '@loop.inner', 'Select inner loop' },
}
for lhs, spec in pairs(select_maps) do
  vim.keymap.set({ 'x', 'o' }, lhs, function() select.select_textobject(spec[1], 'textobjects') end, { desc = spec[2] })
end

-- Move between textobjects (note: `]c`/`[c` are kept for gitsigns hunks, so classes use `]k`/`[k`)
vim.keymap.set({ 'n', 'x', 'o' }, ']f', function() move.goto_next_start('@function.outer', 'textobjects') end, { desc = 'Next function start' })
vim.keymap.set({ 'n', 'x', 'o' }, ']F', function() move.goto_next_end('@function.outer', 'textobjects') end, { desc = 'Next function end' })
vim.keymap.set({ 'n', 'x', 'o' }, '[f', function() move.goto_previous_start('@function.outer', 'textobjects') end, { desc = 'Previous function start' })
vim.keymap.set({ 'n', 'x', 'o' }, '[F', function() move.goto_previous_end('@function.outer', 'textobjects') end, { desc = 'Previous function end' })

vim.keymap.set({ 'n', 'x', 'o' }, ']k', function() move.goto_next_start('@class.outer', 'textobjects') end, { desc = 'Next class start' })
vim.keymap.set({ 'n', 'x', 'o' }, ']K', function() move.goto_next_end('@class.outer', 'textobjects') end, { desc = 'Next class end' })
vim.keymap.set({ 'n', 'x', 'o' }, '[k', function() move.goto_previous_start('@class.outer', 'textobjects') end, { desc = 'Previous class start' })
vim.keymap.set({ 'n', 'x', 'o' }, '[K', function() move.goto_previous_end('@class.outer', 'textobjects') end, { desc = 'Previous class end' })

-- Swap parameters
vim.keymap.set('n', '<leader>a', function() swap.swap_next '@parameter.inner' end, { desc = 'Swap with next parameter' })
vim.keymap.set('n', '<leader>A', function() swap.swap_previous '@parameter.inner' end, { desc = 'Swap with previous parameter' })
