-- Virtual column at the spefic column. Currently it's set to 80, (default for
-- my projects, but should be configured more flexible, according to the
-- project or specific filetype).
vim.pack.add { 'https://github.com/lukas-reineke/virt-column.nvim' }

require('virt-column').setup { virtcolumn = '+1' }
