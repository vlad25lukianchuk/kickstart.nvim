-- Personal options and base keymaps.
-- Loaded from SECTION 1 of `init.lua`.

-- Set language to defualt (English)
vim.api.nvim_exec2('language en_US', {})

-- Nerd Font is installed and selected in the terminal, so enable the icons.
-- Overrides kickstart's default in SECTION 1 of `init.lua`; this module is
-- required at the end of that section, before anything reads the variable.
vim.g.have_nerd_font = true

-- Treat `*.h` as C++. Since 0.13 Neovim falls back to C unless a line near the
-- top of the header starts with `class`, `namespace`, `template` or `using`.
-- See `:help filetype-overrule` and `:help ft-c-syntax`.
vim.g.filetype_h = 'cpp'

-- Turn off the hosts for plugins written in Node, Perl, Python or Ruby. No
-- plugin here needs them, and `:checkhealth` warns about each missing one.
-- Remove the matching line if a plugin ever asks for one. See `:help provider`.
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')
