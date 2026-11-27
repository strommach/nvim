 vim.pack.add { 'https://github.com/strommach/cygnus.lua' }

local cygnus = require 'cygnus'

cygnus.setup {
	doc_view = {
		split = 'vsplit', -- 'split' (default) or 'vsplit' for full docs
	},
}

vim.keymap.set('n', '<leader>cd', cygnus.open, { desc = 'Cygnus: Search docs' })
vim.keymap.set('n', '<leader>ck', cygnus.lookup_cword, { desc = 'Cygnus: Full doc under cursor' })
vim.keymap.set('n', '<leader>cs', function()

cygnus.lookup_cword { short = true }

end, { desc = 'Cygnus: Short doc under cursor' })
