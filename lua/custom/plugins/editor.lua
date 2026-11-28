-- Editing plugins (ported ideas from nyoom.nvim's :editor modules)

-- [[ Word wrap ]] Soft-wrap prose filetypes at word boundaries (code stays unwrapped)
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Soft-wrap prose filetypes',
  group = vim.api.nvim_create_augroup('custom-word-wrap', { clear = true }),
  pattern = { 'markdown', 'text', 'tex', 'plaintex', 'gitcommit', 'NeogitCommitMessage', 'octo' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

-- [[ Scratch buffer ]] :Scratch [filetype]  (default: lua; run `:%lua` to evaluate it)
vim.api.nvim_create_user_command('Scratch', function(args)
  local ft = args.args ~= '' and args.args or 'lua'
  local buf = vim.api.nvim_create_buf(true, true)
  vim.bo[buf].filetype = ft
  vim.bo[buf].buftype = 'nofile'
  vim.bo[buf].bufhidden = 'hide'
  vim.api.nvim_win_set_buf(0, buf)
  if ft == 'lua' then
    vim.api.nvim_buf_set_lines(buf, 0, -1, true, {
      '-- Scratch buffer: not saved anywhere. `:w <name>` to keep it.',
      '-- Run `:%lua` to evaluate the whole buffer, or select lines and `:lua`.',
      '',
      '',
    })
    vim.api.nvim_win_set_cursor(0, { 4, 0 })
  end
end, { nargs = '?', complete = 'filetype', desc = 'Open a scratch buffer' })

-- [[ Folding ]] nvim-ufo. zR open all, zM close all, zK peek folded lines
vim.o.foldcolumn = '1'
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

---@module 'lazy'
---@type LazySpec
return {
  {
    'kevinhwang91/nvim-ufo',
    event = 'BufReadPost',
    dependencies = { 'kevinhwang91/promise-async' },
    keys = {
      { 'zR', function() require('ufo').openAllFolds() end, desc = 'Open all folds' },
      { 'zM', function() require('ufo').closeAllFolds() end, desc = 'Close all folds' },
      {
        'zK',
        function()
          if not require('ufo').peekFoldedLinesUnderCursor() then vim.lsp.buf.hover() end
        end,
        desc = 'Peek fold (or LSP hover)',
      },
    },
    opts = {
      -- LSP folds when the server supports them, otherwise indentation
      provider_selector = function() return { 'lsp', 'indent' } end,
    },
  },

  -- Jump anywhere on screen by typing a couple of characters
  -- s = jump, S = select treesitter node, r (after an operator) = remote action
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {},
    keys = {
      { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end, desc = 'Flash' },
      { 'S', mode = { 'n', 'x', 'o' }, function() require('flash').treesitter() end, desc = 'Flash Treesitter' },
      { 'r', mode = 'o', function() require('flash').remote() end, desc = 'Remote Flash' },
      { 'R', mode = { 'o', 'x' }, function() require('flash').treesitter_search() end, desc = 'Treesitter Search' },
      { '<c-s>', mode = { 'c' }, function() require('flash').toggle() end, desc = 'Toggle Flash Search' },
    },
  },
}
