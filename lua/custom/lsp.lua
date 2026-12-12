-- Personal LSP server configurations and extra Mason tools.
-- Merged into kickstart's `servers` table in SECTION 6 of `init.lua`.

-- Remap clangd switch between sourcesn and headers to smaller command
vim.api.nvim_create_user_command('Cssh', 'LspClangdSwitchSourceHeader', {})
vim.api.nvim_create_user_command('Cssi', 'LspClangdShowSymbolInfo', {})

---@type table<string, vim.lsp.Config>
local servers = {
  clangd = {
    -- nvim-lspconfig's list without `c.doxygen` and `cpp.doxygen`, which
    -- `:checkhealth vim.lsp` reports as unknown filetypes.
    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
  },
  cmake = {
    -- cmake-language-server reads this from the LSP init options, and accepts
    -- a single directory rather than a list of candidates.
    init_options = {
      buildDirectory = 'build',
    },
  },
  ruby_lsp = {},
  rubocop = {},
  dockerls = {},
  bashls = {},
  jsonls = {},
  texlab = {
    settings = {
      texlab = {
        auxDirectory = 'build', -- generated files live in build/ (see .latexmkrc)
        build = {
          executable = 'latexmk',
          args = { '-pdf', '-interaction=nonstopmode', '-synctex=1', '%f' },
          onSave = true,
          logDirectory = 'build', -- so build errors/warnings still surface in nvim
          pdfDirectory = 'build', -- where the PDF is (used by forward search later)
        },
        chktex = {
          onOpenAndSave = true,
          onEdit = false,
        },
        latexFormatter = 'latexindent',
        latexindent = {
          ['local'] = 'latexindent.yaml',
          modifyLineBreaks = false,
        },
      },
    },
  },
  pylsp = {
    settings = {
      pylsp = {
        configurationSources = { 'flake8' },
        plugins = {
          flake8 = {
            enabled = true,
          },
          black = { enabled = false },
          autopep8 = { enabled = false },
          mccabe = { enabled = false },
          pycodestyle = { enabled = false },
          pyflakes = { enabled = false },
          pylint = { enabled = false },
          yapf = { enabled = false },
        },
      },
    },
  },
  -- Merged on top of kickstart's own lua_ls config, which sets up the
  -- runtime library paths and hands formatting to stylua.
  lua_ls = {
    settings = {
      Lua = {
        completion = {
          callSnippet = 'Replace',
        },
      },
    },
  },
}

-- Extra Mason packages that are not language servers, so they do not show up
-- as keys in `servers` above.
local tools = {
  'clang-format',
  'flake8',
  'jsonlint',
  'markdownlint', -- nvim-lint, markdown
  'prettier', -- conform, markdown
  -- 'pylint', -- nvim-lint, python
  'shellcheck',
  'shfmt',
  'yapf', -- conform, python
}

return { servers = servers, tools = tools }
