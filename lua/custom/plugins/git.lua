-- Git plugins (ported ideas from nyoom.nvim's neogit +forge +diffview module)

---@module 'lazy'
---@type LazySpec
return {
  -- Magit-style git interface
  {
    'NeogitOrg/neogit',
    cmd = 'Neogit',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'sindrets/diffview.nvim',
      'nvim-telescope/telescope.nvim',
    },
    keys = {
      { '<leader>gg', '<cmd>Neogit<CR>', desc = 'Neo[g]it status' },
      { '<leader>gc', '<cmd>Neogit commit<CR>', desc = 'Neogit [c]ommit' },
    },
    opts = {},
  },

  -- Side-by-side diffs and file history
  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory', 'DiffviewToggleFiles' },
    keys = {
      { '<leader>gd', '<cmd>DiffviewOpen<CR>', desc = '[D]iff working tree' },
      { '<leader>gf', '<cmd>DiffviewFileHistory %<CR>', desc = '[F]ile history' },
      { '<leader>gl', '<cmd>DiffviewFileHistory<CR>', desc = 'Branch [l]og' },
      { '<leader>gq', '<cmd>DiffviewClose<CR>', desc = '[Q]uit diffview' },
    },
    opts = {},
  },

  -- GitHub issues & PRs inside Neovim (uses your `gh` CLI login)
  {
    'pwntester/octo.nvim',
    cmd = 'Octo',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
      'nvim-tree/nvim-web-devicons',
    },
    keys = {
      { '<leader>gp', '<cmd>Octo pr list<CR>', desc = 'GitHub [p]ull requests' },
      { '<leader>gi', '<cmd>Octo issue list<CR>', desc = 'GitHub [i]ssues' },
    },
    opts = { picker = 'telescope' },
  },
}
