require "nvchad.autocmds"

-- match the terminal background to the theme's background, so Ghostty's
-- (transparent-style) titlebar and window padding blend into nvim instead of
-- showing as a lighter strip. OSC 11 sets the terminal bg, OSC 111 resets it.
local function term_send(seq)
  if vim.api.nvim_ui_send then
    vim.api.nvim_ui_send(seq)
  else
    io.stdout:write(seq)
  end
end

-- global Normal bg. Don't use `link = false` here: that resolves through the
-- hl namespace of the last drawn window, and while the theme picker is open
-- that's the picker's Normal (volt's black2, still from the previous theme
-- when NvThemeReload fires). That made the terminal bg lag one theme behind.
local function normal_bg()
  local hl = vim.api.nvim_get_hl(0, { name = "Normal" })
  for _ = 1, 10 do
    if not hl.link then break end
    hl = vim.api.nvim_get_hl(0, { name = hl.link })
  end
  return hl.bg
end

local function sync_term_bg()
  local bg = normal_bg()
  if bg then
    term_send(string.format("\027]11;#%06x\027\\", bg))
    return
  end
  -- transparent mode: Normal has no bg, so use the theme's bg directly.
  -- Ghostty still applies background-opacity to it, it just gets the theme tint
  local ok, base30 = pcall(require("base46").get_theme_tb, "base_30")
  if ok and base30 and base30.black then
    term_send("\027]11;" .. base30.black .. "\027\\")
  end
end

-- base46's transparency (glassy.lua) skips the snacks picker/explorer, so they
-- stayed a solid darker_black box. Clear their bg too and give the borders the
-- theme's grey, like glassy does for Telescope. Titles and cursorline stay.
local function glassy_snacks()
  if not require("nvconfig").base46.transparency then return end
  local base30 = require("base46").get_theme_tb "base_30"
  local function clear(name, extra)
    local hl = vim.api.nvim_get_hl(0, { name = name })
    hl.bg = nil
    vim.api.nvim_set_hl(0, name, vim.tbl_extend("force", hl, extra or {}))
  end
  for _, name in ipairs { "SnacksPicker", "SnacksPickerInput", "SnacksPickerPrompt", "SnacksPickerTotals" } do
    clear(name)
  end
  clear("SnacksPickerBorder", { fg = base30.grey })
  clear("SnacksPickerInputBorder", { fg = base30.grey })
end

local function on_theme()
  glassy_snacks()
  -- theme picker (<leader>th/uC): its default border = false look uses volt's
  -- solid ExDarkBg, and volt resets those groups on every open/preview, so
  -- clearing them doesn't stick. border = true draws on plain Normal (cleared
  -- by glassy) with a thin border. The picker reads this on each open.
  local nvconfig = require "nvconfig"
  nvconfig.themepicker.border = nvconfig.base46.transparency
  sync_term_bg()
end

local group = vim.api.nvim_create_augroup("SyncTermBg", { clear = true })
vim.api.nvim_create_autocmd({ "UIEnter", "ColorScheme" }, { group = group, callback = on_theme })
-- base46 (NvChad themes / <leader>uC picker / <leader>uB) fires this instead of ColorScheme
vim.api.nvim_create_autocmd("User", { group = group, pattern = "NvThemeReload", callback = on_theme })
vim.api.nvim_create_autocmd({ "UILeave", "VimSuspend" }, {
  group = group,
  callback = function() term_send "\027]111\027\\" end,
})
vim.api.nvim_create_autocmd("VimResume", { group = group, callback = sync_term_bg })

-- show : command suggestions automatically while typing (requires nvim 0.12+)
if vim.fn.exists "*wildtrigger" == 1 then
  vim.api.nvim_create_autocmd("CmdlineChanged", {
    group = vim.api.nvim_create_augroup("CmdlineAutocomplete", { clear = true }),
    pattern = ":",
    callback = function()
      if vim.fn.getcmdline() ~= "" then
        vim.fn.wildtrigger()
      end
    end,
  })
end
