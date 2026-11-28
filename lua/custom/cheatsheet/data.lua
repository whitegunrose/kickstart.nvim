-- Cheat sheet entries for <leader>? (see lua/custom/cheatsheet/init.lua).
--
-- Each section is { title = '...', items = { ... } }. Each item:
--   k    = keys as you type them ('<leader>' = Space)        (required)
--   d    = what it does                                      (required)
--   m    = mode: 'n' (default), 'i', 'x' (visual), 'o' (after an operator), 'c', 't'
--   ctx  = where it works, when it's not everywhere (e.g. 'Neogit status window')
--   note = longer explanation, shown in the preview pane and searched by the picker
--   cmd  = what <Enter> runs: an Ex command string or a Lua function
--   feed = false: don't press the keys for you on <Enter> (for keys that edit text)
--
-- <Enter> runs `cmd` if there is one, otherwise presses the keys for you when the
-- entry is a normal-mode key that works everywhere. Everything else just shows info.
--
-- Keymaps with a `desc` that aren't listed here still show up automatically under
-- "Live keymaps", so this file only has to cover what Neovim can't discover itself.

---@class CheatItem
---@field k string
---@field d string
---@field m? string
---@field ctx? string
---@field note? string
---@field cmd? string|function
---@field feed? boolean

---@type { title: string, items: CheatItem[] }[]
return {
  {
    title = 'Help & discovery',
    items = {
      {
        k = '<leader>?',
        d = 'This cheat sheet',
        note = 'Fuzzy-search every key and command in this config. Enter runs the entry when it can. Also :Cheatsheet.',
      },
      {
        k = '<leader>',
        d = 'Pause after Space to see the which-key menu',
        feed = false,
        note = 'which-key pops up instantly (delay = 0) showing every key under the prefix you typed. Works for any prefix: g, z, [, ], <C-w>, gs ...',
      },
      { k = '<leader>sk', d = 'Search every keymap (Telescope)' },
      { k = '<leader>sh', d = 'Search Neovim :help' },
      { k = '<leader>sc', d = 'Search Ex commands' },
      { k = '<leader>ss', d = 'Search all Telescope pickers' },
      { k = '<leader>sn', d = 'Search your Neovim config files' },
      { k = ':WhichKey', d = 'Show which-key for all mappings', cmd = 'WhichKey' },
      { k = ':checkhealth', d = 'Diagnose problems with Neovim, plugins, LSP', cmd = 'checkhealth' },
      { k = ':Tutor', d = 'Interactive Vim tutorial', cmd = 'Tutor' },
      { k = ':Inspect', d = 'Show highlight groups / treesitter captures under the cursor', cmd = 'Inspect' },
      {
        k = 'K',
        d = 'Hover docs (LSP) / :help for word under cursor',
        note = 'In a code buffer with an LSP, shows documentation in a float. Press K again to enter the float.',
      },
    },
  },

  {
    title = 'Search (Telescope)',
    items = {
      { k = '<leader>sf', d = 'Find files' },
      { k = '<leader>sg', d = 'Live grep (search text in project)', note = 'Uses ripgrep. Respects .gitignore.' },
      { k = '<leader>sw', d = 'Grep the word under the cursor (or visual selection)' },
      { k = '<leader>/', d = 'Fuzzy search inside the current buffer' },
      { k = '<leader>s/', d = 'Live grep only in open files' },
      { k = '<leader><leader>', d = 'Switch between open buffers' },
      { k = '<leader>s.', d = 'Recent files' },
      { k = '<leader>sd', d = 'Search diagnostics' },
      { k = '<leader>sr', d = 'Resume the last Telescope search' },
      { k = ':Telescope colorscheme', d = 'Preview installed colorschemes', cmd = 'Telescope colorscheme' },
      { k = ':TodoTelescope', d = 'Search TODO/FIXME/NOTE/HACK comments', cmd = 'TodoTelescope' },
      {
        k = '<C-/>',
        m = 'i',
        ctx = 'Inside any Telescope picker',
        d = 'Show all picker keys (insert mode)',
        note = 'In normal mode inside the picker, press ? instead.',
      },
      { k = '<C-n> / <C-p>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Next / previous result' },
      { k = '<C-x> / <C-v> / <C-t>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Open result in split / vsplit / tab' },
      { k = '<Tab>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Mark result (multi-select)' },
      {
        k = '<C-q>',
        m = 'i',
        ctx = 'Inside any Telescope picker',
        d = 'Send all results to the quickfix list',
        note = 'Great combo: <leader>sg, type a search, <C-q>, then edit the results in quicker.nvim and :w to apply.',
      },
      { k = '<M-q>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Send marked results to the quickfix list' },
      { k = '<C-u> / <C-d>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Scroll the preview' },
      { k = '<Esc>', m = 'i', ctx = 'Inside any Telescope picker', d = 'Go to normal mode in the picker (j/k to move, q/Esc to close)' },
    },
  },

  {
    title = 'Jump around (flash.nvim)',
    items = {
      {
        k = 's',
        m = 'n/x/o',
        d = 'Flash jump: type 1-2 chars, then the label',
        note = 'Press s, type a couple of letters of where you want to go, then press the colored label that appears there. Works across windows. In operator mode: ds<label> deletes up to there.',
      },
      {
        k = 'S',
        m = 'n/x/o',
        d = 'Flash treesitter: select a syntax node',
        note = 'Labels every enclosing node (argument, call, block, function...). Press a label to select it. Try vS or yS.',
      },
      {
        k = 'r',
        m = 'o',
        d = 'Remote flash: act on text elsewhere, cursor stays',
        feed = false,
        note = 'Example: yr then jump-label then iw yanks a word somewhere else on screen without moving your cursor.',
      },
      { k = 'R', m = 'o/x', d = 'Treesitter search: pick a node around a search match' },
      { k = '<C-s>', m = 'c', d = 'Toggle flash labels during a / or ? search' },
      {
        k = 'f F t T',
        d = 'Enhanced: labels shown, ; and , (or f again) repeat',
        feed = false,
        note = 'flash upgrades the normal f/F/t/T motions: they can jump across lines and highlight the targets.',
      },
    },
  },

  {
    title = 'Editing',
    items = {
      {
        k = 'gsa{motion}{char}',
        m = 'n/x',
        d = 'Surround: add (gsaiw) wraps word in parens)',
        feed = false,
        note = 'mini.surround, moved to gs because s is flash. Examples: gsaiw" wraps a word in quotes, in visual mode gsa) wraps the selection.',
      },
      { k = 'gsd{char}', d = 'Surround: delete (gsd" removes surrounding quotes)', feed = false },
      { k = 'gsr{old}{new}', d = "Surround: replace (gsr)' turns (x) into 'x')", feed = false },
      { k = 'gsf / gsF', m = 'n/x/o', d = 'Surround: find next / previous surrounding', feed = false },
      { k = 'gsh{char}', d = 'Surround: highlight surrounding', feed = false },
      { k = 'gsn', d = 'Surround: change how many lines are searched', feed = false },
      {
        k = 'a / i + ) ] } > b',
        m = 'o/x',
        d = 'Text objects for brackets (b = any bracket)',
        feed = false,
        note = 'mini.ai. ci) change inside parens, dab delete around any bracket, va] select around square brackets.',
      },
      {
        k = 'a / i + \' " ` q',
        m = 'o/x',
        d = 'Text objects for quotes (q = any quote)',
        feed = false,
        note = 'ciq changes inside the nearest quotes of any kind.',
      },
      { k = 'a / i + f', m = 'o/x', d = 'Text object: function call', feed = false, note = 'dif deletes the arguments of a call: foo(a, b) -> foo().' },
      { k = 'a / i + a', m = 'o/x', d = 'Text object: function argument', feed = false, note = 'daa deletes one argument plus its comma. cia changes it.' },
      { k = 'a / i + t', m = 'o/x', d = 'Text object: HTML/XML tag', feed = false },
      {
        k = 'in / an / il / al + obj',
        m = 'o/x',
        d = 'Next / last text object (e.g. cinq, dal))',
        feed = false,
        note = 'Works even if the cursor is not inside it yet: cin) changes inside the next parens on the line.',
      },
      { k = 'g[ / g]', m = 'n/x/o', d = 'Move to left / right edge of a text object', feed = false },
      { k = 'gcc', d = 'Toggle comment on the line', feed = false },
      { k = 'gc{motion}', m = 'n/x', d = 'Toggle comment (gcap = paragraph, gc in visual)', feed = false },
      {
        k = '(automatic)',
        d = 'Autopairs: typing ( [ { " inserts the closing pair',
        feed = false,
        note = 'nvim-autopairs. Press the closing char to jump over it. <BS> deletes both.',
      },
      {
        k = '<leader>f',
        m = 'n/x',
        d = 'Format the buffer (conform.nvim)',
        note = 'Also runs automatically on save (except C/C++). Lua uses stylua, others fall back to the LSP formatter.',
      },
      { k = ':ConformInfo', d = 'Show which formatters apply to this file', cmd = 'ConformInfo' },
      {
        k = ':GuessIndent',
        d = 'Re-detect tabs vs spaces for this file',
        cmd = 'GuessIndent',
        note = 'guess-indent.nvim already runs on open; use this after big pastes.',
      },
      { k = '[<Space> / ]<Space>', d = 'Add an empty line above / below', feed = false },
      { k = '.', d = 'Repeat the last change', feed = false },
      { k = 'u / <C-r>', d = 'Undo / redo (undo history survives restarts)', feed = false },
      {
        k = ':Undotree',
        d = 'Visual undo history tree',
        cmd = 'packadd nvim.undotree | Undotree',
        note = 'Built into Neovim 0.12 as an optional package; Enter loads it for you.',
      },
      {
        k = ':Scratch [filetype]',
        d = 'Open a throwaway scratch buffer (default: Lua)',
        cmd = 'Scratch',
        note = 'Not saved anywhere. :%lua runs the whole buffer. :w name.lua keeps it. :Scratch markdown for notes.',
      },
      {
        k = '(automatic)',
        d = 'Word wrap in Markdown, text, LaTeX, commit messages',
        feed = false,
        note = 'Soft wrap at word boundaries for prose file types only. Code stays unwrapped. Set in lua/custom/plugins/editor.lua.',
      },
      { k = '<C-y>', m = 'i', d = 'Accept completion (blink.cmp)', note = 'Also auto-imports and expands snippets when the LSP sends them.' },
      { k = '<C-space>', m = 'i', d = 'Open completion menu / toggle its docs' },
      { k = '<C-n> / <C-p>', m = 'i', d = 'Next / previous completion item' },
      { k = '<C-e>', m = 'i', d = 'Close the completion menu' },
      { k = '<C-b> / <C-f>', m = 'i', d = 'Scroll completion docs' },
      { k = '<Tab> / <S-Tab>', m = 'i', d = 'Jump to next / previous snippet placeholder' },
      { k = '<C-k>', m = 'i', d = 'Toggle function signature help' },
      { k = '<Tab>', m = 'c', d = 'Complete in the : command line' },
    },
  },

  {
    title = 'Folding (nvim-ufo)',
    items = {
      {
        k = 'za',
        d = 'Toggle the fold under the cursor',
        feed = false,
        note = 'Folds come from the LSP when it supports them, otherwise from indentation. The fold column is left of the line numbers; click it too.',
      },
      { k = 'zo / zc', d = 'Open / close one fold', feed = false },
      { k = 'zO / zC', d = 'Open / close folds recursively', feed = false },
      { k = 'zR', d = 'Open all folds' },
      { k = 'zM', d = 'Close all folds' },
      { k = 'zK', d = 'Peek inside a closed fold (else LSP hover)' },
      { k = 'zj / zk', d = 'Move to next / previous fold', feed = false },
      { k = '[z / ]z', d = 'Move to start / end of the current fold', feed = false },
    },
  },

  {
    title = 'LSP & diagnostics',
    items = {
      { k = 'grd', ctx = 'Code buffer with an LSP', d = 'Go to definition (jump back with <C-t>)' },
      { k = 'grr', ctx = 'Code buffer with an LSP', d = 'Find references' },
      { k = 'gri', ctx = 'Code buffer with an LSP', d = 'Go to implementation' },
      { k = 'grt', ctx = 'Code buffer with an LSP', d = 'Go to type definition' },
      { k = 'grD', ctx = 'Code buffer with an LSP', d = 'Go to declaration (e.g. C header)' },
      { k = 'grn', ctx = 'Code buffer with an LSP', d = 'Rename symbol everywhere' },
      { k = 'gra', m = 'n/x', ctx = 'Code buffer with an LSP', d = 'Code action (fixes, imports, refactors)' },
      { k = 'gO', ctx = 'Code buffer with an LSP', d = 'Document symbols (Telescope)' },
      { k = 'gW', ctx = 'Code buffer with an LSP', d = 'Workspace symbols (Telescope)' },
      { k = '<leader>th', ctx = 'LSP that supports inlay hints', d = 'Toggle inlay hints' },
      { k = '<C-s>', m = 'i', ctx = 'Code buffer with an LSP', d = 'Signature help (built-in)' },
      { k = ']d / [d', d = 'Next / previous diagnostic (opens a float)' },
      { k = '<C-w>d', d = 'Show diagnostics under the cursor' },
      { k = '<leader>q', d = 'Put diagnostics in the location list' },
      { k = '<leader>xx', d = 'All diagnostics (Trouble)' },
      { k = '<leader>xX', d = 'This buffer’s diagnostics (Trouble)' },
      { k = '<leader>xs', d = 'Symbols outline (Trouble)' },
      { k = '<leader>xl', d = 'Definitions / references panel (Trouble)' },
      { k = ':lsp restart', d = 'Restart the language server(s) for this buffer', cmd = 'lsp restart' },
      { k = ':lsp stop / :lsp enable', d = 'Stop / start an LSP', feed = false },
      { k = ':checkhealth vim.lsp', d = 'See which LSPs are attached and their status', cmd = 'checkhealth vim.lsp' },
      {
        k = ':Mason',
        d = 'Install / update LSPs, formatters, debuggers',
        cmd = 'Mason',
        note = 'Press g? inside Mason for its keys. Servers in init.lua `servers` table are installed automatically.',
      },
      { k = '(automatic)', d = 'markdownlint runs on Markdown files', feed = false, note = 'nvim-lint, on BufEnter / BufWritePost / InsertLeave.' },
    },
  },

  {
    title = 'Debugging (nvim-dap)',
    items = {
      {
        k = '<F5>',
        d = 'Start / continue debugging',
        note = 'Go (delve), C/C++/ARM (codelldb), Java (jdtls + java-debug). For Java: open a .java file, <leader>b, then <F5>.',
      },
      { k = '<F1> / <F2> / <F3>', d = 'Step into / over / out' },
      { k = '<F7>', d = 'Toggle the debug UI (see last session)' },
      { k = '<leader>b', d = 'Toggle breakpoint' },
      { k = '<leader>B', d = 'Conditional breakpoint' },
      { k = '<leader>dc', d = 'Continue' },
      { k = '<leader>do / <leader>di / <leader>dO', d = 'Step over / into / out', feed = false },
      { k = '<leader>db', d = 'Toggle breakpoint' },
      { k = '<leader>dr', d = 'Open the debug REPL (lldb console)' },
      { k = '<leader>du', d = 'Toggle the debug UI' },
    },
  },

  {
    title = 'Git',
    items = {
      {
        k = '<leader>gg',
        d = 'Neogit status (Magit-style git UI)',
        note = 'Stage with s, commit with c then c, push with P then p. Press ? inside for everything.',
      },
      { k = '<leader>gc', d = 'Neogit commit' },
      { k = '<leader>lg', d = 'LazyGit in a floating window' },
      {
        k = '<leader>gd',
        d = 'Diffview: diff working tree vs HEAD',
        note = 'Side-by-side diff of every changed file. <leader>gq closes it. :DiffviewOpen main..HEAD compares branches.',
      },
      { k = '<leader>gf', d = 'Diffview: history of the current file' },
      { k = '<leader>gl', d = 'Diffview: branch log / history' },
      { k = '<leader>gq', d = 'Close Diffview' },
      {
        k = '<leader>gh',
        d = 'Git hunk mode (hydra)',
        note = 'Sticky mode: J/K next/prev hunk, s stage, u undo stage, S stage buffer, p preview, b/B blame. Esc exits.',
      },
      { k = '<leader>gp', d = 'GitHub pull requests (Octo)' },
      { k = '<leader>gi', d = 'GitHub issues (Octo)' },
      { k = ':Gitsigns blame', d = 'Blame the whole file in a side panel', cmd = 'Gitsigns blame' },
      { k = ':Gitsigns toggle_current_line_blame', d = 'Inline blame for the current line', cmd = 'Gitsigns toggle_current_line_blame' },
      { k = ':Gitsigns diffthis', d = 'Diff this file against the index', cmd = 'Gitsigns diffthis' },
      { k = ']c / [c', ctx = 'In a diff (Diffview, :Gitsigns diffthis)', d = 'Next / previous change' },
    },
  },

  {
    title = 'Git hunk mode (<leader>gh)',
    items = {
      { k = 'J / K', ctx = 'After <leader>gh', d = 'Next / previous hunk' },
      { k = 's', ctx = 'After <leader>gh', d = 'Stage hunk' },
      { k = 'u', ctx = 'After <leader>gh', d = 'Undo last stage' },
      { k = 'S', ctx = 'After <leader>gh', d = 'Stage the whole buffer' },
      { k = 'p', ctx = 'After <leader>gh', d = 'Preview hunk' },
      { k = 'b / B', ctx = 'After <leader>gh', d = 'Blame line / full blame' },
      { k = '<Esc>', ctx = 'After <leader>gh', d = 'Leave hunk mode' },
    },
  },

  {
    title = 'Neogit (inside the status window)',
    items = {
      { k = '?', ctx = 'Neogit status', d = 'Show every Neogit key' },
      {
        k = 's / u',
        ctx = 'Neogit status',
        d = 'Stage / unstage file or hunk under cursor',
        note = 'Works on a file line, a hunk, or a visual selection of lines.',
      },
      { k = 'S / U', ctx = 'Neogit status', d = 'Stage all unstaged / unstage all staged' },
      { k = '<C-s>', ctx = 'Neogit status', d = 'Stage everything' },
      { k = 'x', ctx = 'Neogit status', d = 'Discard change under cursor' },
      { k = '<Tab> / za', ctx = 'Neogit status', d = 'Expand / collapse to see the diff' },
      { k = '1 2 3 4', ctx = 'Neogit status', d = 'Set fold depth for everything' },
      { k = '<CR>', ctx = 'Neogit status', d = 'Open the file' },
      {
        k = 'c',
        ctx = 'Neogit status',
        d = 'Commit menu (then c = commit, a = amend, e = extend)',
        note = 'Write the message, then :wq (or <C-c><C-c>) to commit; :q! to abort.',
      },
      { k = 'P / p', ctx = 'Neogit status', d = 'Push menu / pull menu' },
      { k = 'f', ctx = 'Neogit status', d = 'Fetch menu' },
      { k = 'b', ctx = 'Neogit status', d = 'Branch menu (checkout, create, delete)' },
      { k = 'l', ctx = 'Neogit status', d = 'Log menu' },
      { k = 'd', ctx = 'Neogit status', d = 'Diff menu (opens Diffview)' },
      { k = 'Z', ctx = 'Neogit status', d = 'Stash menu' },
      { k = 'm / r', ctx = 'Neogit status', d = 'Merge menu / rebase menu' },
      { k = 'A / v / X', ctx = 'Neogit status', d = 'Cherry-pick / revert / reset menus' },
      { k = 't / M / w', ctx = 'Neogit status', d = 'Tag / remote / worktree menus' },
      { k = '$', ctx = 'Neogit status', d = 'Show git command history (what Neogit ran)' },
      { k = 'q', ctx = 'Neogit status', d = 'Close Neogit' },
    },
  },

  {
    title = 'Diffview (inside a diff)',
    items = {
      { k = '<Tab> / <S-Tab>', ctx = 'Diffview', d = 'Next / previous changed file' },
      { k = '- or s', ctx = 'Diffview file panel', d = 'Stage / unstage file' },
      { k = 'S / U', ctx = 'Diffview file panel', d = 'Stage all / unstage all' },
      { k = 'X', ctx = 'Diffview file panel', d = 'Restore file (discard changes)' },
      { k = '<leader>e', ctx = 'Diffview', d = 'Focus the file panel' },
      { k = '<leader>b', ctx = 'Diffview', d = 'Toggle the file panel (overrides breakpoint key here)' },
      { k = 'g<C-x>', ctx = 'Diffview', d = 'Cycle diff layouts' },
      { k = '[x / ]x', ctx = 'Diffview merge conflict', d = 'Previous / next conflict' },
      {
        k = '<leader>co / ct / cb / ca',
        ctx = 'Diffview merge conflict',
        d = 'Choose ours / theirs / base / all',
        note = 'Capital letters (cO, cT, cB, cA) apply to the whole file. dx deletes the conflict region.',
      },
      { k = 'g?', ctx = 'Diffview', d = 'Show every Diffview key' },
      { k = 'y', ctx = 'Diffview file history', d = 'Copy commit hash' },
      { k = ':DiffviewOpen main..HEAD', d = 'Compare any two revisions', feed = false },
    },
  },

  {
    title = 'GitHub (Octo)',
    items = {
      { k = ':Octo pr list', d = 'List pull requests', cmd = 'Octo pr list' },
      { k = ':Octo pr create', d = 'Create a pull request from this branch', cmd = 'Octo pr create' },
      { k = ':Octo pr checkout', d = 'Check out a PR locally', cmd = 'Octo pr checkout' },
      { k = ':Octo pr checks', d = 'See CI status for the current PR', cmd = 'Octo pr checks' },
      { k = ':Octo review start', d = 'Start reviewing the current PR', cmd = 'Octo review start' },
      { k = ':Octo issue create', d = 'Create an issue', cmd = 'Octo issue create' },
      { k = ':Octo issue list', d = 'List issues', cmd = 'Octo issue list' },
      { k = ':Octo search', d = 'Search GitHub issues / PRs', feed = false },
      { k = '<CR>', ctx = 'Octo PR or issue buffer', d = 'Show available actions for this PR / issue' },
      { k = '<leader>ca / <leader>cr', ctx = 'Octo PR or issue buffer', d = 'Add comment / reply' },
      { k = '<leader>pm / psm / prm', ctx = 'Octo PR buffer', d = 'Merge / squash-merge / rebase-merge the PR' },
      { k = '<leader>po', ctx = 'Octo PR buffer', d = 'Check out the PR' },
      { k = '<leader>pd / <leader>pf', ctx = 'Octo PR buffer', d = 'Show PR diff / changed files' },
      { k = '<leader>va', ctx = 'Octo PR buffer', d = 'Add a reviewer' },
      { k = '<leader>la / <leader>ld', ctx = 'Octo PR or issue buffer', d = 'Add / remove label' },
      { k = '<leader>ic / <leader>io', ctx = 'Octo PR or issue buffer', d = 'Close / reopen' },
      { k = '<C-b>', ctx = 'Octo PR or issue buffer', d = 'Open in the browser' },
      { k = '<C-y>', ctx = 'Octo PR or issue buffer', d = 'Copy URL' },
      { k = ']c / [c', ctx = 'Octo PR or issue buffer', d = 'Next / previous comment' },
      { k = ']q / [q', ctx = 'Octo review', d = 'Next / previous changed file' },
      { k = '<C-c>', ctx = 'Octo review', d = 'Close the review tab' },
    },
  },

  {
    title = 'Files (neo-tree)',
    items = {
      { k = '<leader>nt', d = 'Toggle neo-tree (file tree on the right) open / closed', note = 'Opens with the current file highlighted. Press <leader>nt again from any window to close it.' },
      { k = '\\', d = 'Open neo-tree at the current file (\\ inside the tree closes it)' },
      { k = '<CR>', ctx = 'neo-tree', d = 'Open file / expand folder' },
      { k = 's / S / t', ctx = 'neo-tree', d = 'Open in vsplit / split / new tab' },
      { k = 'w', ctx = 'neo-tree', d = 'Open in a window you pick by letter' },
      { k = 'P', ctx = 'neo-tree', d = 'Toggle floating preview' },
      { k = 'a / A', ctx = 'neo-tree', d = 'Add file (end with / for a folder) / add folder' },
      { k = 'd / r / b', ctx = 'neo-tree', d = 'Delete / rename / rename keeping extension' },
      { k = 'y / x / p', ctx = 'neo-tree', d = 'Copy / cut / paste file' },
      { k = 'c / m', ctx = 'neo-tree', d = 'Copy to / move to (type a path)' },
      { k = 'H', ctx = 'neo-tree', d = 'Show / hide hidden files' },
      { k = '/', ctx = 'neo-tree', d = 'Fuzzy filter the tree' },
      { k = '<BS> / .', ctx = 'neo-tree', d = 'Go up a folder / make this folder the root' },
      { k = '[g / ]g', ctx = 'neo-tree', d = 'Previous / next git-modified file' },
      { k = 'z / C', ctx = 'neo-tree', d = 'Collapse all / collapse this node' },
      { k = 'o', ctx = 'neo-tree', d = 'Order by… (then c d g m n s t)' },
      { k = '< / >', ctx = 'neo-tree', d = 'Switch source: files / buffers / git status' },
      { k = '?', ctx = 'neo-tree', d = 'Show every neo-tree key' },
      { k = ':Neotree git_status', d = 'Tree of only changed files', cmd = 'Neotree git_status' },
      { k = ':Neotree buffers', d = 'Tree of open buffers', cmd = 'Neotree buffers' },
      { k = 'gx', d = 'Open file path or URL under cursor in the system app' },
    },
  },

  {
    title = 'Windows',
    items = {
      { k = '<C-h> <C-j> <C-k> <C-l>', d = 'Move to the window left / down / up / right', feed = false },
      {
        k = '<leader>w',
        d = 'Window mode (hydra): keep pressing keys',
        note = 'hjkl move, HJKL resize, = equalize, s/v split, q close, o only, p pick by letter. Esc exits.',
      },
      { k = '<leader>wp', d = 'Pick a window by letter' },
      { k = '<C-w>s / <C-w>v', d = 'Split horizontally / vertically', feed = false },
      { k = '<C-w>q / <C-w>o', d = 'Close window / close all others', feed = false },
      { k = '<C-w>=', d = 'Make all windows equal size' },
      { k = '<C-w>x', d = 'Swap with the next window', feed = false },
      { k = '<C-w>T', d = 'Move window to a new tab', feed = false },
      { k = '<leader>z', d = 'Zen mode: centered, distraction-free', note = 'zen-mode.nvim. Run again (or :q in the zen window) to leave.' },
      { k = '[b / ]b', d = 'Previous / next buffer' },
    },
  },

  {
    title = 'Tabs (bufferline)',
    items = {
      {
        k = '<S-h> / <S-l>',
        d = 'Previous / next tab',
        note = 'Each tab is an open buffer (file). Replaces Vim’s H / L (jump to top / bottom of screen); use zt / zb or <C-u> / <C-d> instead.',
      },
      { k = '<leader>cp', d = 'Choose a tab by letter' },
      { k = '<leader>cc', d = 'Close this tab (keeps your window layout)' },
      { k = '<leader>cx', d = 'Close a tab by letter' },
      { k = '<leader>co', d = 'Close all other tabs', note = 'Inside a Diffview merge conflict, <leader>co means "choose ours" instead.' },
      { k = '<leader>ch / <leader>cl', d = 'Close tabs to the left / right' },
      { k = '<leader>cP', d = 'Pin / unpin this tab (pinned tabs stay left and survive close-others)' },
      { k = '<leader>c[ / <leader>c]', d = 'Move this tab left / right' },
      { k = '(mouse)', d = 'Click a tab to switch, right-click or × to close', feed = false },
    },
  },

  {
    title = 'Window mode (<leader>w)',
    items = {
      { k = 'h j k l', ctx = 'After <leader>w', d = 'Move between windows' },
      { k = 'H J K L', ctx = 'After <leader>w', d = 'Resize the window' },
      { k = '=', ctx = 'After <leader>w', d = 'Equalize sizes' },
      { k = 's / v', ctx = 'After <leader>w', d = 'Split horizontally / vertically' },
      { k = 'q', ctx = 'After <leader>w', d = 'Close window' },
      { k = 'o', ctx = 'After <leader>w', d = 'Close all other windows (and exit)' },
      { k = 'p', ctx = 'After <leader>w', d = 'Pick a window by letter (and exit)' },
      { k = '<Esc>', ctx = 'After <leader>w', d = 'Leave window mode' },
    },
  },

  {
    title = 'Lists: quickfix, Trouble, TODOs',
    items = {
      { k = ']q / [q', d = 'Next / previous quickfix item' },
      { k = ']l / [l', d = 'Next / previous location list item' },
      { k = ':copen', d = 'Open the quickfix list', cmd = 'copen' },
      { k = '> / <', ctx = 'Quickfix window', d = 'Show more / less code around each result (quicker.nvim)' },
      {
        k = '(edit + :w)',
        ctx = 'Quickfix window',
        d = 'Edit lines in the quickfix list, :w applies to the files',
        note = 'quicker.nvim makes the quickfix list editable. Search-and-replace across a project: <leader>sg, <C-q>, edit, :w.',
      },
      { k = '<leader>xQ / <leader>xL', d = 'Quickfix / location list in Trouble' },
      { k = '<CR> / o', ctx = 'Trouble window', d = 'Jump to item / jump and close Trouble' },
      { k = 'p / P', ctx = 'Trouble window', d = 'Preview item / toggle auto-preview' },
      { k = '} / {', ctx = 'Trouble window', d = 'Next / previous item' },
      { k = 's', ctx = 'Trouble window', d = 'Cycle the severity filter' },
      { k = 'gb', ctx = 'Trouble window', d = 'Only show the current buffer' },
      { k = 'q / ?', ctx = 'Trouble window', d = 'Close / show Trouble keys' },
      { k = ':TodoTrouble', d = 'All TODO/FIXME comments in Trouble', cmd = 'TodoTrouble' },
      { k = ':TodoQuickFix', d = 'All TODO/FIXME comments in quickfix', cmd = 'TodoQuickFix' },
    },
  },

  {
    title = 'Terminal',
    items = {
      { k = '<leader>tt', d = 'Toggle the floating terminal' },
      { k = '<Esc><Esc>', m = 't', d = 'Leave terminal mode (back to normal mode)' },
      { k = ':2ToggleTerm', d = 'Open a second, separate terminal', cmd = '2ToggleTerm' },
      { k = ':TermSelect', d = 'Pick one of your open terminals', cmd = 'TermSelect' },
      { k = ':TermExec cmd="…"', d = 'Run a shell command in the terminal', feed = false, note = 'Example: :TermExec cmd="go test ./..."' },
    },
  },

  {
    title = 'UI & appearance',
    items = {
      { k = ':Alpha', d = 'Open the start screen', cmd = 'Alpha', note = 'f find file, n new, r recent, g grep, G Neogit, c config, l Lazy, q quit.' },
      { k = ':Noice history', d = 'Every message you missed', cmd = 'Noice history' },
      { k = ':Noice last', d = 'Show the last message again', cmd = 'Noice last' },
      { k = ':Noice errors', d = 'Show only errors', cmd = 'Noice errors' },
      { k = ':Noice dismiss', d = 'Clear all popup messages', cmd = 'Noice dismiss' },
      { k = ':SmearCursorToggle', d = 'Turn the smear cursor animation on / off', cmd = 'SmearCursorToggle' },
      {
        k = ':IBLToggle',
        d = 'Turn indent guides on / off',
        cmd = 'IBLToggle',
        note = 'indent-blankline. The guide for the block your cursor is in is drawn brighter (scope). :IBLToggleScope toggles just that.',
      },
      {
        k = '(config)',
        d = 'Comment color / transparency settings',
        feed = false,
        note = 'Comment brightness: comment_color in init.lua (oxocarbon section). Transparency: the three nvim_set_hl(... bg = none) lines there, plus background-opacity in Ghostty’s config.',
      },
      {
        k = '(automatic)',
        d = 'Cursorline changes color with the mode',
        feed = false,
        note = 'modes.nvim. Copy, delete, insert and visual each have a color. Override with the ModesCopy / ModesDelete / ModesInsert / ModesVisual highlights.',
      },
      { k = '<Esc>', d = 'Clear search highlighting' },
      { k = ':set wrap! / :set spell!', d = 'Toggle line wrap / spell-check', feed = false },
    },
  },

  {
    title = 'Files & formats',
    items = {
      { k = ':MarkdownPreviewToggle', ctx = 'Markdown file', d = 'Live preview in the browser', cmd = 'MarkdownPreviewToggle' },
      { k = ':CsvViewToggle', ctx = 'CSV file', d = 'Show the CSV as aligned columns', cmd = 'CsvViewToggle' },
      { k = '<Tab> / <S-Tab>', ctx = 'CSV view', d = 'Next / previous field' },
      { k = '<Enter> / <S-Enter>', ctx = 'CSV view', d = 'Next / previous row' },
      { k = 'if / af', m = 'o/x', ctx = 'CSV view', d = 'Text object: inside / around a field' },
      { k = ':DiffTool a b', d = 'Diff two files or folders (built-in)', feed = false, note = 'Optional Neovim 0.12 package: :packadd nvim.difftool first.' },
    },
  },

  {
    title = 'Plugins & tools',
    items = {
      { k = ':Lazy', d = 'Plugin manager UI', cmd = 'Lazy', note = 'U update, S sync, X clean, P profile, ? help.' },
      { k = ':Lazy update', d = 'Update all plugins', cmd = 'Lazy update' },
      { k = ':Lazy profile', d = 'See what slows down startup', cmd = 'Lazy profile' },
      { k = ':Mason', d = 'Manage LSPs, formatters, linters, debuggers', cmd = 'Mason' },
      { k = ':TSUpdate', d = 'Update treesitter parsers', cmd = 'TSUpdate' },
    },
  },

  {
    title = 'Vim essentials',
    items = {
      { k = '<C-o> / <C-i>', d = 'Jump back / forward through where you’ve been', feed = false },
      { k = '<C-t>', d = 'Jump back after go-to-definition', feed = false },
      { k = '* / #', d = 'Search the word under the cursor forward / backward', feed = false },
      { k = ':%s/old/new/g', d = 'Replace in the file (live preview while typing)', feed = false },
      { k = 'q{a-z} … q / @{a-z}', d = 'Record a macro / play it (Q replays the last)', feed = false },
      { k = 'Y', d = 'Yank to end of line (clipboard is shared with macOS)', feed = false },
      { k = 'gv', d = 'Reselect the last visual selection', feed = false },
      { k = 'zz / zt / zb', d = 'Scroll so the cursor is centered / top / bottom', feed = false },
      { k = ':wa / :qa', d = 'Save all / quit all', feed = false },
    },
  },
}
