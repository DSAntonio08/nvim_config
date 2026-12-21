-- drop NvChad's LSP keymaps (gD, <leader>wa/wr/wl, <leader>D, <leader>ra); LazyVim ones are in lua/mappings.lua
require("nvchad.configs.lspconfig").on_attach = function() end
require("nvchad.configs.lspconfig").defaults()

-- clangd: allow it to query cross-compilers (PlatformIO toolchains like avr-g++,
-- xtensa-esp32-elf-g++, arm-none-eabi-g++ ...) for their system headers and target.
-- Without this, clangd uses the host (arm64 macOS) target and can't find avr/*.h etc.
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--header-insertion=never",
    "--query-driver=" .. vim.env.HOME .. "/.platformio/packages/toolchain-*/bin/*",
  },
})

-- rust_analyzer: nvim-lspconfig falls back to `.git` when there is no Cargo.toml or
-- rust-project.json, which makes rust-analyzer fail with FetchWorkspaceError on
-- standalone .rs files inside a git repo (giving zero completions/snippets/diagnostics).
-- Pass detachedFiles instead so standalone files get full stdlib completions & diagnostics.
local ra_default = vim.lsp.config["rust_analyzer"] or {}
local ra_root_dir = ra_default.root_dir
local ra_before_init = ra_default.before_init
local ra_pending_detached = nil

vim.lsp.config("rust_analyzer", {
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    if vim.fs.root(fname, { "Cargo.toml", "rust-project.json" }) then
      return ra_root_dir(bufnr, on_dir)
    end
    -- Keep nvim-lspconfig's library-file reuse (jumping into stdlib / crates.io)
    ra_root_dir(bufnr, function(dir)
      if dir then
        for _, client in ipairs(vim.lsp.get_clients { name = "rust_analyzer" }) do
          if client.config.root_dir == dir then
            on_dir(dir)
            return
          end
        end
      end
      -- Standalone .rs file (no Cargo.toml / rust-project.json)
      ra_pending_detached = fname
      on_dir(nil)
    end)
  end,
  reuse_client = function(client, config, bufnr)
    if client.name ~= config.name or client:is_stopped() then
      return false
    end
    if not config.root_dir then
      local fname = ra_pending_detached or vim.api.nvim_buf_get_name(bufnr or 0)
      return not client.config.root_dir and client.config._detached_file == fname
    end
    return client.config.root_dir == config.root_dir
  end,
  before_init = function(init_params, config)
    if ra_before_init then
      ra_before_init(init_params, config)
    end
    if not config.root_dir then
      local fname = ra_pending_detached or vim.api.nvim_buf_get_name(0)
      ra_pending_detached = nil
      if fname ~= "" then
        config._detached_file = fname
        local opts = vim.deepcopy(init_params.initializationOptions or {})
        opts.detachedFiles = { fname }
        init_params.initializationOptions = opts
      end
    end
  end,
})

local servers = {
  "clangd",
  "lua_ls",
  "pyright",
  "rust_analyzer",
  "texlab", -- LaTeX: \ref/\cite/command completion + diagnostics (compiling is VimTeX's job)
  "ts_ls",
}
vim.lsp.enable(servers)
-- LSP keymaps live in lua/mappings.lua (so they win over NvChad's defaults)
