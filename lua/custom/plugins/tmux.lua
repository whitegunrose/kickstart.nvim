-- Seamless Ctrl + h/j/k/l navigation between Neovim splits and tmux panes.
-- The tmux half is `christoomey/vim-tmux-navigator` in ~/.tmux.conf.
-- These mappings replace kickstart's <C-w><C-h> etc. ones in init.lua.

---@module 'lazy'
---@type LazySpec
return {
  {
    'christoomey/vim-tmux-navigator',
    cmd = {
      'TmuxNavigateLeft',
      'TmuxNavigateDown',
      'TmuxNavigateUp',
      'TmuxNavigateRight',
      'TmuxNavigatePrevious',
    },
    keys = {
      { '<C-h>', '<cmd>TmuxNavigateLeft<cr>', desc = 'Move focus left (nvim/tmux)' },
      { '<C-j>', '<cmd>TmuxNavigateDown<cr>', desc = 'Move focus down (nvim/tmux)' },
      { '<C-k>', '<cmd>TmuxNavigateUp<cr>', desc = 'Move focus up (nvim/tmux)' },
      { '<C-l>', '<cmd>TmuxNavigateRight<cr>', desc = 'Move focus right (nvim/tmux)' },
    },
  },
}
