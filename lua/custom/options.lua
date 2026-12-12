-- Personal options and base keymaps.
-- Loaded from SECTION 1 of `init.lua`.

-- Set language to defualt (English)
vim.api.nvim_exec2('language en_US', {})

-- Nerd Font is installed and selected in the terminal, so enable the icons.
-- Overrides kickstart's default in SECTION 1 of `init.lua`; this module is
-- required at the end of that section, before anything reads the variable.
vim.g.have_nerd_font = true

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')
