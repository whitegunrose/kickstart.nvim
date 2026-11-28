-- Add indentation guides even on blank lines

---@module 'lazy'
---@type LazySpec
return {
  'lukas-reineke/indent-blankline.nvim',
  -- Enable `lukas-reineke/indent-blankline.nvim`
  -- See `:help ibl`
  main = 'ibl',
  event = { 'BufReadPost', 'BufNewFile' },
  ---@module 'ibl'
  ---@type ibl.config
  opts = function()
    -- keep guides off the start screen and plugin windows (added to ibl's own default list)
    local excluded = vim.deepcopy(require('ibl.config').default_config.exclude.filetypes)
    vim.list_extend(excluded, { 'alpha', 'neo-tree', 'Trouble', 'trouble', 'lazy', 'mason', 'noice', 'toggleterm', 'NeogitStatus', 'DiffviewFiles', 'octo' })
    return {
      indent = { char = '│' },
      scope = { enabled = true }, -- the guide for the block your cursor is in is brighter
      exclude = { filetypes = excluded },
    }
  end,
}
