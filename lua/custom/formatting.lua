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
      -- No conform formatter for cmake: `lsp_format = 'fallback'` hands it to
      -- cmake-language-server, which runs the `cmake-format` found on $PATH.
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
    markdown = { 'prettier' },
    sh = {},
  },
}
