-- <leader>? cheat sheet: a Telescope picker over lua/custom/cheatsheet/data.lua
-- plus every live keymap that has a description.
--
--   require('custom.cheatsheet').open()          -- the picker (<leader>?, :Cheatsheet)
--   require('custom.cheatsheet').export(path)    -- write all entries to JSON (:CheatsheetExport)

local M = {}

local LIVE_TITLE = 'Live keymaps'

--- '<leader>sf' -> canonical form used to compare against live keymaps.
---@param keys string
---@return string
local function normalize(keys)
  local leader = vim.g.mapleader or '\\'
  local expanded = keys:gsub('<[Ll]eader>', leader == ' ' and '<Space>' or leader)
  return vim.fn.keytrans(vim.keycode(expanded))
end

--- Live keymap lhs (already readable, e.g. '<C-W>d' or ' sf') -> form with <leader>.
---@param lhs string
---@return string
local function pretty_lhs(lhs)
  local t = lhs
  if vim.g.mapleader == ' ' then t = t:gsub('^ ', '<leader>'):gsub('^<Space>', '<leader>') end
  return t
end

--- Every individual key an entry documents, so live keymaps it covers aren't listed twice.
--- 'gsd{char}' -> gsd, gsdn, gsdl   'zo / zc' -> zo, zc   '<C-h> <C-j>' -> <C-h>, <C-j>
---@param keys string
---@return string[]
local function alternatives(keys)
  local out = {}
  local function add(k)
    k = k:gsub('{.-}', '')
    if k == '' then return end
    table.insert(out, k)
    -- mini.ai / mini.surround also map "next" and "last" variants of each key
    table.insert(out, k .. 'n')
    table.insert(out, k .. 'l')
  end
  for _, part in ipairs(vim.split(keys, ' / ', { plain = true })) do
    part = vim.trim(part)
    add(part)
    if part:find ' ' and not part:find '^:' then
      for word in part:gmatch '%S+' do
        add(word)
      end
    end
  end
  return out
end

--- A single normal-mode key sequence with no placeholders or alternatives.
---@param item CheatItem
local function feedable(item)
  if item.feed == false or item.ctx then return false end
  if item.m and item.m ~= 'n' then return false end
  if item.k:find '^:' or item.k:find '^%(' then return false end
  if item.k:find ' / ' or item.k:find '{' or item.k:find '…' then return false end
  return true
end

--- Collect curated + live entries.
---@param bufnr integer buffer to read buffer-local (e.g. LSP) keymaps from
---@return table[]
function M.entries(bufnr)
  local data = require 'custom.cheatsheet.data'
  local out, seen = {}, {}

  for _, section in ipairs(data) do
    for _, item in ipairs(section.items) do
      local e = vim.tbl_extend('force', { section = section.title }, item)
      if not item.cmd and feedable(item) then e.feedkeys = item.k end
      table.insert(out, e)
      for _, mode in ipairs(vim.split(item.m or 'n', '/', { plain = true })) do
        for _, alt in ipairs(alternatives(item.k)) do
          seen[mode .. ' ' .. normalize(alt)] = true
        end
      end
    end
  end

  -- Anything mapped with a desc that the data file doesn't already cover.
  local modes = { 'n', 'x', 'o', 'i', 't' }
  for _, mode in ipairs(modes) do
    local maps = vim.list_extend(vim.api.nvim_get_keymap(mode), vim.api.nvim_buf_get_keymap(bufnr, mode))
    for _, map in ipairs(maps) do
      local lhs = map.lhs or ''
      local key = mode .. ' ' .. normalize(pretty_lhs(lhs))
      -- skip Neovim's own defaults that just point at :help (e.g. "x Q = :help v_Q-default")
      local is_help_stub = map.desc and map.desc:find '^:help '
      if map.desc and map.desc ~= '' and not is_help_stub and not lhs:find '<Plug>' and not seen[key] then
        seen[key] = true
        table.insert(out, {
          section = LIVE_TITLE,
          k = pretty_lhs(lhs),
          d = map.desc,
          m = mode,
          ctx = map.buffer == 1 and 'This buffer only' or nil,
          note = 'Found automatically from the live keymaps (not in the cheat sheet data file).',
          feedkeys = mode == 'n' and lhs or nil,
          live = true,
        })
      end
    end
  end

  return out
end

---@param e table
---@return string|nil
local function action_text(e)
  if type(e.cmd) == 'string' then return 'Enter runs  :' .. e.cmd end
  if type(e.cmd) == 'function' then return 'Enter runs this action' end
  if e.feedkeys then return 'Enter presses  ' .. e.k .. '  for you' end
  return nil
end

---@param e table
local function run(e)
  if type(e.cmd) == 'function' then return e.cmd() end
  if type(e.cmd) == 'string' then return vim.cmd(e.cmd) end
  if e.feedkeys then
    local keys = e.live and e.feedkeys or normalize(e.k)
    return vim.api.nvim_feedkeys(vim.keycode(keys), 'm', false)
  end
  local where = e.ctx and ('Works in: ' .. e.ctx) or ('Mode: ' .. (e.m or 'n'))
  vim.notify(string.format('%s  —  %s\n%s', e.k, e.d, where), vim.log.levels.INFO, { title = 'Cheat sheet' })
end

local MODE_NAMES = { n = 'normal', i = 'insert', x = 'visual', o = 'after an operator (d, c, y…)', c = 'command line', t = 'terminal' }

local function preview_lines(e)
  local modes = vim.tbl_map(function(m) return MODE_NAMES[m] or m end, vim.split(e.m or 'n', '/', { plain = true }))
  local lines = {
    '# ' .. e.k,
    '',
    e.d,
    '',
    '- **Section:** ' .. e.section,
    '- **Mode:** ' .. table.concat(modes, ', '),
    '- **Works in:** ' .. (e.ctx or 'everywhere'),
  }
  if e.note then vim.list_extend(lines, { '', unpack(vim.split(e.note, '\n')) }) end
  local action = action_text(e)
  vim.list_extend(lines, { '', '---', action and ('*' .. action .. '*') or '*Enter shows a reminder (this one only works in its context)*' })
  return lines
end

function M.open()
  local ok = pcall(require, 'telescope')
  if not ok then return vim.notify('Cheat sheet needs telescope.nvim', vim.log.levels.ERROR) end

  local pickers = require 'telescope.pickers'
  local finders = require 'telescope.finders'
  local conf = require('telescope.config').values
  local previewers = require 'telescope.previewers'
  local actions = require 'telescope.actions'
  local action_state = require 'telescope.actions.state'
  local entry_display = require 'telescope.pickers.entry_display'

  local origin_buf = vim.api.nvim_get_current_buf()
  local items = M.entries(origin_buf)

  local displayer = entry_display.create {
    separator = '  ',
    items = { { width = 24 }, { width = 26 }, { remaining = true } },
  }

  pickers
    .new({}, {
      prompt_title = 'Cheat sheet  (type to search keys, descriptions & notes)',
      results_title = string.format('%d entries   <CR> run   <C-/> picker keys', #items),
      finder = finders.new_table {
        results = items,
        entry_maker = function(e)
          return {
            value = e,
            ordinal = table.concat({ e.section, e.k, e.d, e.ctx or '', e.note or '' }, ' '),
            display = function()
              return displayer {
                { e.section, e.live and 'Comment' or 'TelescopeResultsIdentifier' },
                { e.k, 'Special' },
                { e.ctx and (e.d .. '  [' .. e.ctx .. ']') or e.d },
              }
            end,
          }
        end,
      },
      sorter = conf.generic_sorter {},
      previewer = previewers.new_buffer_previewer {
        title = 'Details',
        define_preview = function(self, entry)
          vim.api.nvim_buf_set_lines(self.state.bufnr, 0, -1, false, preview_lines(entry.value))
          vim.bo[self.state.bufnr].filetype = 'markdown'
          vim.wo[self.state.winid].wrap = true
          vim.wo[self.state.winid].linebreak = true
        end,
      },
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          local selection = action_state.get_selected_entry()
          actions.close(prompt_bufnr)
          if selection then vim.schedule(function() run(selection.value) end) end
        end)
        return true
      end,
    })
    :find()
end

--- Write every entry (curated + live) as JSON, e.g. for a standalone Go TUI.
---@param path? string defaults to stdpath('data')/cheatsheet.json
function M.export(path)
  path = path or (vim.fn.stdpath 'data' .. '/cheatsheet.json')
  local rows = {}
  for _, e in ipairs(M.entries(vim.api.nvim_get_current_buf())) do
    table.insert(rows, {
      section = e.section,
      keys = e.k,
      desc = e.d,
      mode = e.m or 'n',
      context = e.ctx,
      note = e.note,
      command = type(e.cmd) == 'string' and e.cmd or nil,
      live = e.live or false,
    })
  end
  local f = assert(io.open(path, 'w'))
  f:write(vim.json.encode(rows))
  f:close()
  vim.notify(string.format('Wrote %d cheat sheet entries to %s', #rows, path), vim.log.levels.INFO, { title = 'Cheat sheet' })
  return path
end

return M
