-- UI plugins (ported ideas from nyoom.nvim's :ui modules)

---@module 'lazy'
---@type LazySpec
return {
  -- Start screen
  {
    'goolord/alpha-nvim',
    lazy = false,
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      local dashboard = require 'alpha.themes.dashboard'
      dashboard.section.header.val = {
        [[██╗    ██╗██╗  ██╗██╗████████╗███████╗██████╗  ██████╗ ███████╗███████╗]],
        [[██║    ██║██║  ██║██║╚══██╔══╝██╔════╝██╔══██╗██╔═══██╗██╔════╝██╔════╝]],
        [[██║ █╗ ██║███████║██║   ██║   █████╗  ██████╔╝██║   ██║███████╗█████╗  ]],
        [[██║███╗██║██╔══██║██║   ██║   ██╔══╝  ██╔══██╗██║   ██║╚════██║██╔══╝  ]],
        [[╚███╔███╔╝██║  ██║██║   ██║   ███████╗██║  ██║╚██████╔╝███████║███████╗]],
        [[ ╚══╝╚══╝ ╚═╝  ╚═╝╚═╝   ╚═╝   ╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚══════╝]],
      }
      dashboard.section.buttons.val = {
        dashboard.button('f', '  Find file', '<cmd>Telescope find_files<CR>'),
        dashboard.button('n', '  New file', '<cmd>ene <BAR> startinsert<CR>'),
        dashboard.button('r', '  Recent files', '<cmd>Telescope oldfiles<CR>'),
        dashboard.button('g', '  Grep', '<cmd>Telescope live_grep<CR>'),
        dashboard.button('G', '  Neogit', '<cmd>Neogit<CR>'),
        dashboard.button('c', '  Config', '<cmd>Telescope find_files cwd=' .. vim.fn.stdpath 'config' .. '<CR>'),
        dashboard.button('l', '󰒲  Lazy', '<cmd>Lazy<CR>'),
        dashboard.button('q', '  Quit', '<cmd>qa<CR>'),
      }
      require('alpha').setup(dashboard.opts)
    end,
  },

  -- Cursorline / cursor color changes with the current mode
  -- (modes.nvim moved from GitHub to SourceHut; it has no setup(), it enables itself.
  --  Colors come from Diagnostic* highlights; override with the ModesCopy/Delete/Insert/Visual groups)
  {
    url = 'https://git.sr.ht/~mellow/modes.nvim',
    name = 'modes.nvim',
    lazy = false,
  },

  -- Fancy cmdline, messages and popups
  {
    'folke/noice.nvim',
    event = 'VeryLazy',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {
      lsp = {
        -- fidget.nvim already shows LSP progress, and blink.cmp shows signature help
        progress = { enabled = false },
        signature = { enabled = false },
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
        },
      },
      presets = {
        bottom_search = true, -- classic bottom cmdline for / and ?
        command_palette = true, -- cmdline and popupmenu together at the top
        long_message_to_split = true, -- long messages go to a split
        lsp_doc_border = true, -- borders on hover docs
      },
    },
  },

  -- Diagnostics / references / symbols list
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (Trouble)' },
      { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer Diagnostics (Trouble)' },
      { '<leader>xs', '<cmd>Trouble symbols toggle focus=false<cr>', desc = 'Symbols (Trouble)' },
      { '<leader>xl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP Defs/Refs (Trouble)' },
      { '<leader>xL', '<cmd>Trouble loclist toggle<cr>', desc = 'Location List (Trouble)' },
      { '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix List (Trouble)' },
    },
  },

  -- Prettier, editable quickfix list (nyoom used nvim-pqf, which is now archived)
  -- In the quickfix window: > / < expand / collapse surrounding context
  {
    'stevearc/quicker.nvim',
    event = 'FileType qf',
    opts = {
      keys = {
        { '>', function() require('quicker').expand { before = 2, after = 2, add_to_existing = true } end, desc = 'Expand quickfix context' },
        { '<', function() require('quicker').collapse() end, desc = 'Collapse quickfix context' },
      },
    },
  },

  -- Visually pick a window by letter (also used by neo-tree's `w` mapping)
  {
    's1n7ax/nvim-window-picker',
    name = 'window-picker',
    version = '2.*',
    lazy = true,
    opts = { hint = 'floating-big-letter' },
  },

  -- Hydras: "sticky" sub-modes so you can repeat keys without re-typing the prefix
  {
    'nvimtools/hydra.nvim',
    event = 'VeryLazy',
    config = function()
      local Hydra = require 'hydra'

      -- <leader>w : window mode. Press keys repeatedly, <Esc> to leave.
      Hydra {
        name = 'Windows',
        mode = 'n',
        body = '<leader>w',
        config = { invoke_on_body = true, hint = { type = 'window', position = 'bottom' } },
        hint = [[
 Move: _h_ _j_ _k_ _l_   Resize: _H_ _J_ _K_ _L_  _=_ equalize
 Split: _s_ horiz  _v_ vert   _q_ close   _o_ only   _p_ pick window
 _<Esc>_ exit
]],
        heads = {
          { 'h', '<C-w>h' },
          { 'j', '<C-w>j' },
          { 'k', '<C-w>k' },
          { 'l', '<C-w>l' },
          { 'H', '<C-w>3<' },
          { 'L', '<C-w>3>' },
          { 'J', '<C-w>2-' },
          { 'K', '<C-w>2+' },
          { '=', '<C-w>=' },
          { 's', '<C-w>s' },
          { 'v', '<C-w>v' },
          { 'q', '<C-w>c' },
          { 'o', '<C-w>o', { exit = true } },
          {
            'p',
            function()
              local win = require('window-picker').pick_window()
              if win then vim.api.nvim_set_current_win(win) end
            end,
            { exit = true },
          },
          { '<Esc>', nil, { exit = true } },
        },
      }

      -- <leader>gh : git hunk mode (gitsigns)
      Hydra {
        name = 'Git hunks',
        mode = { 'n', 'x' },
        body = '<leader>gh',
        config = {
          invoke_on_body = true,
          color = 'pink',
          hint = { type = 'window', position = 'bottom' },
        },
        hint = [[
 _J_ next hunk   _s_ stage hunk     _p_ preview hunk   _b_ blame line
 _K_ prev hunk   _u_ undo stage     _S_ stage buffer   _B_ blame full
 _<Esc>_ exit
]],
        heads = {
          { 'J', function() require('gitsigns').nav_hunk 'next' end },
          { 'K', function() require('gitsigns').nav_hunk 'prev' end },
          { 's', '<cmd>Gitsigns stage_hunk<CR>' },
          { 'u', '<cmd>Gitsigns undo_stage_hunk<CR>' },
          { 'S', '<cmd>Gitsigns stage_buffer<CR>' },
          { 'p', '<cmd>Gitsigns preview_hunk<CR>' },
          { 'b', '<cmd>Gitsigns blame_line<CR>' },
          { 'B', function() require('gitsigns').blame_line { full = true } end },
          { '<Esc>', nil, { exit = true } },
        },
      }
    end,
  },

  -- Distraction-free mode (nyoom used true-zen; zen-mode is the maintained equivalent)
  {
    'folke/zen-mode.nvim',
    cmd = 'ZenMode',
    keys = { { '<leader>z', '<cmd>ZenMode<CR>', desc = '[Z]en mode' } },
    opts = {},
  },

  -- Tabs across the top for your open buffers (files)
  {
    'akinsho/bufferline.nvim',
    version = '*',
    event = 'VeryLazy',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    keys = {
      { '<S-h>', '<cmd>BufferLineCyclePrev<CR>', desc = 'Previous tab (buffer)' },
      { '<S-l>', '<cmd>BufferLineCycleNext<CR>', desc = 'Next tab (buffer)' },
      { '<leader>cc', function() require('mini.bufremove').delete(0) end, desc = '[C]lose this tab' },
      { '<leader>co', '<cmd>BufferLineCloseOthers<CR>', desc = '[C]lose [o]ther tabs' },
      { '<leader>ch', '<cmd>BufferLineCloseLeft<CR>', desc = '[C]lose tabs to the left' },
      { '<leader>cl', '<cmd>BufferLineCloseRight<CR>', desc = '[C]lose tabs to the right' },
      { '<leader>cx', '<cmd>BufferLinePickClose<CR>', desc = '[C]lose a tab by letter' },
      { '<leader>cp', '<cmd>BufferLinePick<CR>', desc = '[C]hoose a tab by letter' },
      { '<leader>cP', '<cmd>BufferLineTogglePin<CR>', desc = '[C]ycle pin on this tab' },
      { '<leader>c[', '<cmd>BufferLineMovePrev<CR>', desc = 'Move tab left' },
      { '<leader>c]', '<cmd>BufferLineMoveNext<CR>', desc = 'Move tab right' },
    },
    opts = {
      options = {
        -- closing a tab keeps your window layout (and neo-tree) intact
        close_command = function(bufnr) require('mini.bufremove').delete(bufnr) end,
        right_mouse_command = function(bufnr) require('mini.bufremove').delete(bufnr) end,
        diagnostics = 'nvim_lsp', -- error / warning counts on each tab
        always_show_bufferline = true,
        -- keep the tabs from sitting above neo-tree (which is on the right)
        offsets = {
          { filetype = 'neo-tree', text = 'File Explorer', highlight = 'Directory', text_align = 'left', separator = true },
        },
      },
    },
    config = function(_, opts)
      require('mini.bufremove').setup()
      require('bufferline').setup(opts)
    end,
  },

  -- Animated smear cursor
  {
    'sphamba/smear-cursor.nvim',
    event = 'VeryLazy',
    opts = {},
  },
}
