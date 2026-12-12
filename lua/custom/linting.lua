-- Personal nvim-lint linters, added on top of kickstart's defaults.
-- Loaded from SECTION 10 of `init.lua`, right after `kickstart.plugins.lint`.

local lint = require 'lint'

lint.linters_by_ft.python = { 'pylint' }
lint.linters_by_ft.ruby = { 'rubocop' }
