-- Colorscheme. Replaces kickstart's tokyonight, which is commented out in
-- SECTION 4 of `init.lua`.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
vim.pack.add { 'https://github.com/sainnhe/gruvbox-material' }

vim.g.gruvbox_material_enable_italic = true
vim.cmd.colorscheme 'gruvbox-material'
