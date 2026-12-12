-- Personal conform.nvim overrides.
-- Merged over kickstart's options in SECTION 7 of `init.lua`.

return {
  -- Kickstart ships a whitelist, so every filetype that should be formatted on
  -- save has to be listed here. `sh` is deliberately absent: shell style is not
  -- standardised enough to reformat behind my back.
  format_on_save = function(bufnr)
    local enabled_filetypes = {
      lua = true,
      python = true,
      c = true,
      cpp = true,
      cmake = true,
      markdown = true,
    }
    if enabled_filetypes[vim.bo[bufnr].filetype] then
      return { timeout_ms = 500, lsp_format = 'fallback' }
    else
      return nil
    end
  end,
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'yapf' },
    c = { 'clang-format' },
    cpp = { 'clang-format' },
    cmake = { 'cmake_format' },
    markdown = { 'prettier' },
    sh = {},
  },
  formatters = {
    -- Use the project's own `cmake-format` if its `.venv` has one, so the venv
    -- does not have to be active. Otherwise use the one on $PATH.
    cmake_format = {
      command = require('conform.util').find_executable({ '.venv/bin/cmake-format' }, 'cmake-format'),
      -- It looks for `.cmake-format.py` from its working directory upwards, so
      -- run it next to the file, not wherever nvim was started.
      cwd = function(_, ctx) return ctx.dirname end,
    },
  },
}
