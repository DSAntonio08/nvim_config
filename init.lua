vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "
vim.g.maplocalleader = "\\" -- must be set before lazy loads (LazyVim's default)

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- rebuild base46 cache automatically if missing or if chadrc / active custom theme changed
do
  local cfg_lua = vim.fn.stdpath "config" .. "/lua/"
  local function read_file(path)
    local f = io.open(path, "rb")
    if not f then
      return ""
    end
    local data = f:read "*a"
    f:close()
    return data
  end

  local chadrc = require "chadrc"
  local theme = chadrc.base46 and chadrc.base46.theme or ""
  local cur_stamp = vim.fn.sha256(
    read_file(cfg_lua .. "chadrc.lua") .. "\0" .. read_file(cfg_lua .. "themes/" .. theme .. ".lua")
  )
  local stamp_file = vim.g.base46_cache .. ".stamp"

  if not vim.uv.fs_stat(vim.g.base46_cache .. "defaults") or read_file(stamp_file) ~= cur_stamp then
    require("base46").compile()
    local f = io.open(stamp_file, "wb")
    if f then
      f:write(cur_stamp)
      f:close()
    end
  end
end

-- load theme
dofile(vim.g.base46_cache .. "defaults")
-- Special/Function/Title/... : the start screen links to these. NvChad only
-- loads them with treesitter (first real buffer), so without this the
-- dashboard shows nvim's default turquoise until the theme picker runs.
dofile(vim.g.base46_cache .. "syntax")
dofile(vim.g.base46_cache .. "statusline")
for _, name in ipairs(require("chadrc").base46.integrations or {}) do
  pcall(dofile, vim.g.base46_cache .. name)
end

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)
