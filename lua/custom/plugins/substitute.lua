-- substitute.nvim: operator to substitute text with register contents.
-- Mapped to `gs*` to avoid conflicting with mini.surround (`sa`, `sd`, `sr`, etc.).
-- https://github.com/gbprod/substitute.nvim

vim.pack.add { 'https://github.com/gbprod/substitute.nvim' }

local substitute = require 'substitute'
local exchange = require 'substitute.exchange'

substitute.setup {}

vim.keymap.set('n', 'gs', substitute.operator, { noremap = true, desc = 'Substitute operator' })
vim.keymap.set('n', 'gss', substitute.line, { noremap = true, desc = 'Substitute line' })
vim.keymap.set('n', 'gS', substitute.eol, { noremap = true, desc = 'Substitute to end of line' })
vim.keymap.set('x', 'gs', substitute.visual, { noremap = true, desc = 'Substitute visual selection' })

vim.keymap.set('n', 'gsx', exchange.operator, { noremap = true, desc = 'Exchange operator' })
vim.keymap.set('n', 'gsxx', exchange.line, { noremap = true, desc = 'Exchange line' })
vim.keymap.set('x', 'gsx', exchange.visual, { noremap = true, desc = 'Exchange visual selection' })
vim.keymap.set('n', 'gsxc', exchange.cancel, { noremap = true, desc = 'Exchange cancel' })
