-- <leader>? cheat sheet for this config. Entries live in lua/custom/cheatsheet/data.lua.

vim.keymap.set('n', '<leader>?', function() require('custom.cheatsheet').open() end, { desc = 'Cheat sheet (all keys & commands)' })

vim.api.nvim_create_user_command('Cheatsheet', function() require('custom.cheatsheet').open() end, { desc = 'Open the config cheat sheet' })

vim.api.nvim_create_user_command(
  'CheatsheetExport',
  function(args) require('custom.cheatsheet').export(args.args ~= '' and vim.fn.expand(args.args) or nil) end,
  { nargs = '?', complete = 'file', desc = 'Export the cheat sheet to JSON' }
)

---@module 'lazy'
---@type LazySpec
return {}
