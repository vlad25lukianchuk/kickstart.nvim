-- Personal nvim-lint linters, added on top of kickstart's defaults.
-- Loaded from SECTION 10 of `init.lua`, right after `kickstart.plugins.lint`.

local lint = require 'lint'

lint.linters_by_ft.python = { 'pylint' }
lint.linters_by_ft.ruby = { 'rubocop' }

local function chose_pylint()
  local root = vim.fs.root(0, '.venv')
  local pylint = root and root .. '/.venv/bin/pylint'
  return pylint and vim.fn.executable(pylint) == 1 and pylint or 'pylint'
end

lint.linters.pylint.cmd = chose_pylint()
