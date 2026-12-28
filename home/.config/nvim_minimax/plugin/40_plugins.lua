-- ┌─────────────────────────┐
-- │ Plugins outside of MINI │
-- └─────────────────────────┘
--
-- This file contains installation and configuration of plugins outside of MINI.
-- They significantly improve user experience in a way not yet possible with MINI.
-- These are mostly plugins that provide programming language specific behavior.
--
-- Use this file to install and configure other such plugins.

-- Make concise helpers for installing/adding plugins in two stages
local add = vim.pack.add
local now, now_if_args, later = Config.now, Config.now_if_args, Config.later

-- Colorscheme & transparency =================================================
now(function()
  add({
    { src = 'https://github.com/rose-pine/neovim', name = 'rose-pine' },
    'https://github.com/xiyaowong/transparent.nvim',
  })

  require('transparent').setup({
    extra_groups = {
      'NormalFloat',
    },
  })

  vim.cmd.colorscheme('rose-pine-moon')
end)

-- Tree-sitter ================================================================

-- Tree-sitter is a tool for fast incremental parsing. It converts text into
-- a hierarchical structure (called tree) that can be used to implement advanced
-- and/or more precise actions: syntax highlighting, textobjects, indent, etc.
--
-- Tree-sitter support is built into Neovim (see `:h treesitter`). However, it
-- requires two extra pieces that don't come with Neovim directly:
-- - Language parsers: programs that convert text into trees. Some are built-in
--   (like for Lua), 'nvim-treesitter' provides many others.
--   NOTE: It requires third party software to build and install parsers.
--   See the link for more info in "Requirements" section of the MiniMax README.
-- - Query files: definitions of how to extract information from trees in
--   a useful manner (see `:h treesitter-query`). 'nvim-treesitter' also provides
--   these, while 'nvim-treesitter-textobjects' provides the ones for Neovim
--   textobjects (see `:h text-objects`, `:h MiniAi.gen_spec.treesitter()`).
--
-- Add these plugins now if file (and not 'mini.starter') is shown after startup.
--
-- Troubleshooting:
-- - Run `:checkhealth vim.treesitter nvim-treesitter` to see potential issues.
-- - In case of errors related to queries for Neovim bundled parsers (like `lua`,
--   `vimdoc`, `markdown`, etc.), manually install them via 'nvim-treesitter'
--   with `:TSInstall <language>`. Be sure to have necessary system dependencies
--   (see MiniMax README section for software requirements).
now_if_args(function()
  -- Define hook to update tree-sitter parsers after plugin is updated
  local ts_update = function() vim.cmd('TSUpdate') end
  Config.on_packchanged('nvim-treesitter', { 'update' }, ts_update, ':TSUpdate')

  add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-treesitter/nvim-treesitter-textobjects',
  })

  -- Define languages which will have parsers installed and auto enabled
  -- After changing this, restart Neovim once to install necessary parsers. Wait
  -- for the installation to finish before opening a file for added language(s).
  local languages = {
    'bash',
    'c',
    'cpp',
    'go',
    'gomod',
    'gosum',
    'json',
    'lua',
    'markdown',
    'markdown_inline',
    'python',
    'swift',
    'toml',
    'vimdoc',
    'yaml',
  }
  local isnt_installed = function(lang)
    return #vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false) == 0
  end
  local to_install = vim.tbl_filter(isnt_installed, languages)
  if #to_install > 0 then require('nvim-treesitter').install(to_install) end

  -- Enable tree-sitter after opening a file for a target language
  local filetypes = {}
  for _, lang in ipairs(languages) do
    for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
      table.insert(filetypes, ft)
    end
  end
  local ts_start = function(ev) vim.treesitter.start(ev.buf) end
  Config.new_autocmd('FileType', filetypes, ts_start, 'Start tree-sitter')
end)

-- Language servers ===========================================================

-- Language Server Protocol (LSP) is a set of conventions that power creation of
-- language specific tools. It requires two parts:
-- - Server - program that performs language specific computations.
-- - Client - program that asks server for computations and shows results.
--
-- Here Neovim itself is a client (see `:h vim.lsp`). Language servers need to
-- be installed separately based on your OS, CLI tools, and preferences.
-- See note about 'mason.nvim' at the bottom of the file.
--
-- Neovim's team collects commonly used configurations for most language servers
-- inside 'neovim/nvim-lspconfig' plugin.
--
-- Add it now if file (and not 'mini.starter') is shown after startup.
--
-- Troubleshooting:
-- - Run `:checkhealth vim.lsp` to see potential issues.
now_if_args(function()
  add({
    'https://github.com/mason-org/mason.nvim',
    'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim',
    'https://github.com/neovim/nvim-lspconfig',
  })

  require('mason').setup()
  require('mason-tool-installer').setup({
    ensure_installed = {
      'basedpyright',
      'clang-format',
      'clangd',
      'gopls',
      'lua-language-server',
      'ruff',
      'stylua',
    },
    auto_update = false,
    run_on_start = true,
  })

  -- Custom overrides live in 'after/lsp/' (lua_ls.lua, clangd.lua, sourcekit.lua).
  vim.lsp.enable({
    'basedpyright',
    'clangd',
    'gopls',
    'lua_ls',
    'ruff',
    'sourcekit',
  })
end)

-- Formatting =================================================================

-- Programs dedicated to text formatting (a.k.a. formatters) are very useful.
-- Neovim has built-in tools for text formatting (see `:h gq` and `:h 'formatprg'`).
-- They can be used to configure external programs, but it might become tedious.
--
-- The 'stevearc/conform.nvim' plugin is a good and maintained solution for easier
-- formatting setup.
later(function()
  add({ 'https://github.com/stevearc/conform.nvim' })

  -- See also:
  -- - `:h Conform`
  -- - `:h conform-options`
  -- - `:h conform-formatters`
  require('conform').setup({
    default_format_opts = {
      -- Allow formatting from LSP server if no dedicated formatter is available
      lsp_format = 'fallback',
    },
    formatters_by_ft = {
      c = { 'clang-format' },
      cpp = { 'clang-format' },
      go = { 'gofmt' },
      lua = { 'stylua' },
      python = { 'ruff_format' },
      swift = { 'swiftformat' },
    },
    format_on_save = {
      timeout_ms = 1000,
      lsp_format = 'fallback',
    },
  })
end)

-- Snippets ===================================================================

-- Although 'mini.snippets' provides functionality to manage snippet files, it
-- deliberately doesn't come with those.
--
-- The 'rafamadriz/friendly-snippets' is currently the largest collection of
-- snippet files. They are organized in 'snippets/' directory (mostly) per language.
-- 'mini.snippets' is designed to work with it as seamlessly as possible.
-- See `:h MiniSnippets.gen_loader.from_lang()`.
later(function() add({ 'https://github.com/rafamadriz/friendly-snippets' }) end)

-- Keybind hints ==============================================================
later(function()
  add({ 'https://github.com/folke/which-key.nvim' })

  local wk = require('which-key')
  wk.setup({
    preset = 'helix',
    delay = 200,
    spec = {
      { '<Leader>b', group = 'Buffer' },
      { '<Leader>d', group = 'Diff' },
      { '<Leader>e', group = 'Explore/Edit' },
      { '<Leader>f', group = 'Find' },
      { '<Leader>g', group = 'Git', mode = { 'n', 'x' } },
      { '<Leader>l', group = 'Language', mode = { 'n', 'x' } },
      { '<Leader>m', group = 'Map' },
      { '<Leader>o', group = 'Other' },
      { '<Leader>s', group = 'Session' },
      { '<Leader>t', group = 'Terminal' },
      { '<Leader>u', group = 'UI' },
      { '<Leader>v', group = 'Visits' },
      { '<Leader>y', group = 'Yank context', mode = { 'n', 'x' } },
      { '\\', group = 'Toggle options' },
      { '[', group = 'Prev' },
      { ']', group = 'Next' },
    },
  })

  vim.keymap.set('n', '<Leader>?', function() wk.show({ global = false }) end, { desc = 'Buffer Local Keymaps' })
end)

-- Window / WezTerm split navigation ==========================================
later(function()
  add({ 'https://github.com/mrjones2014/smart-splits.nvim' })

  local ss = require('smart-splits')
  ss.setup({
    move = {
      at_edge = 'stop',
      float = 'previous',
    },
  })

  vim.keymap.set('n', '<C-h>', ss.move_cursor_left,  { desc = 'Move to left split' })
  vim.keymap.set('n', '<C-j>', ss.move_cursor_down,  { desc = 'Move to lower split' })
  vim.keymap.set('n', '<C-k>', ss.move_cursor_up,    { desc = 'Move to upper split' })
  vim.keymap.set('n', '<C-l>', ss.move_cursor_right, { desc = 'Move to right split' })
  vim.keymap.set('n', '<A-h>', ss.resize_left,       { desc = 'Resize split left' })
  vim.keymap.set('n', '<A-j>', ss.resize_down,       { desc = 'Resize split down' })
  vim.keymap.set('n', '<A-k>', ss.resize_up,         { desc = 'Resize split up' })
  vim.keymap.set('n', '<A-l>', ss.resize_right,      { desc = 'Resize split right' })
end)

-- AI diff review & LazyGit ===================================================
later(function()
  add({
    'https://github.com/esmuellert/codediff.nvim',
    'https://github.com/folke/snacks.nvim',
  })

  require('codediff').setup({
    explorer = {
      width = 50,
      auto_open_on_cursor = true,
      view_mode = 'tree',
      line_stats = { enabled = true },
    },
    diff = {
      compact = true,
      compact_context_lines = 8,
      compact_sync_folds = true,
    },
  })

  -- Enable only LazyGit so snacks doesn't overlap with mini.* modules
  require('snacks').setup({
    lazygit = {
      enabled = true,
      configure = true,
    },
  })
end)

-- Honorable mentions =========================================================

-- 'mason-org/mason.nvim' (a.k.a. "Mason") is a great tool (package manager) for
-- installing external language servers, formatters, and linters. It provides
-- a unified interface for installing, updating, and deleting such programs.
--
-- The caveat is that these programs will be set up to be mostly used inside Neovim.
-- If you need them to work elsewhere, consider using other package managers.
--
-- You can use it like so:
-- now_if_args(function()
--   add({ 'https://github.com/mason-org/mason.nvim' })
--   require('mason').setup()
-- end)

-- Beautiful, usable, well maintained color schemes outside of 'mini.nvim' and
-- have full support of its highlight groups. Use if you don't like 'miniwinter'
-- enabled in 'plugin/30_mini.lua' or other suggested 'mini.hues' based ones.
-- Config.now(function()
--  -- Install only those that you need
--  add({
--    'https://github.com/sainnhe/everforest',
--    'https://github.com/Shatur/neovim-ayu',
--    'https://github.com/ellisonleao/gruvbox.nvim',
--  })
--
--   -- Enable only one
--   vim.cmd('color everforest')
-- end)
