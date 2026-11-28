-- Java: language server + debugging via nvim-jdtls
--
-- Why not just `jdtls = {}` in init.lua's LSP server list?
--   Java debugging needs the java-debug-adapter jar passed to jdtls when it starts.
--   nvim-jdtls handles that and registers a `java` debug adapter with nvim-dap.
--   jdtls must NOT also be enabled through vim.lsp.enable, or you'd get two servers.
--
-- Requirements:
--   - Java 21+ to run jdtls itself (your projects can target older Java versions).
--   - Python 3.9+ (Mason's `jdtls` launcher is a Python script).
--   - Mason installs `jdtls` (init.lua) and `java-debug-adapter` (debug.lua).
--
-- To debug: open a .java file, set a breakpoint with <leader>b, press <F5>.
-- nvim-jdtls finds your `main` classes for you.

---@module 'lazy'
---@type LazySpec
return {
  'mfussenegger/nvim-jdtls',
  ft = 'java',
  dependencies = { 'mfussenegger/nvim-dap' },
  config = function()
    local mason = vim.fn.stdpath 'data' .. '/mason'

    local function start_jdtls()
      -- The debug adapter jar(s) Mason installed for java-debug-adapter.
      -- Looked up on every start (not once at load) so a jar installed mid-session is picked up.
      local bundles = vim.fn.glob(mason .. '/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar', true, true)

      local root_dir = vim.fs.root(0, { 'gradlew', 'mvnw', 'pom.xml', 'build.gradle', 'build.gradle.kts', '.git' }) or vim.fn.getcwd()

      -- jdtls keeps an index per project; store it outside the project folder
      local project_name = vim.fn.fnamemodify(root_dir, ':p:h:t')
      local workspace_dir = vim.fn.stdpath 'data' .. '/jdtls-workspace/' .. project_name

      require('jdtls').start_or_attach {
        cmd = { mason .. '/bin/jdtls', '-data', workspace_dir },
        root_dir = root_dir,
        init_options = { bundles = bundles },
      }
    end

    -- Start (or reuse) jdtls for every Java buffer...
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('custom-jdtls', { clear = true }),
      pattern = 'java',
      callback = start_jdtls,
    })

    -- ...including the one that caused this plugin to load
    if vim.bo.filetype == 'java' then start_jdtls() end
  end,
}
