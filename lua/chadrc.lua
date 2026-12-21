-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
--
-- PLAYGROUND (2026-11-18): trying the stock NvChad README look.
-- Old setup (tokyonight + transparent + bordered) is backed up in
-- ~/Documents/nvChad_attempt1/lua/chadrc.lua

---@type ChadrcConfig
local M = {}

M.base46 = {
  -- try: onedark, radium, catppuccin, chiaroscuro, rxyhn, chadracula, gruvchad,
  -- everforest, rosepine, tokyonight, nord, kanagawa ...  (live preview: <leader>uC)
  theme = "catppuccin",
  transparency = true, -- see-through to Ghostty's blur, toggle with <leader>uB
  theme_toggle = { "catppuccin", "one_light" },
  -- theme colors for the LazyVim-style plugins (see lua/plugins/lazyvim.lua)
  integrations = { "snacks", "flash", "trouble", "todo", "grug_far" },

  -- solarized_light, but actually readable: saturated colors that are dark
  -- enough for the cream bg, every kind of token gets its own hue.
  -- only touches solarized_light, other themes stay stock. delete to undo.
  changed_themes = {
    solarized_light = {
      base_16 = {
        base05 = "#2b2420", -- text, variables, operators: warm ink black (was #657b83)
        base08 = "#00796b", -- params, struct fields: teal instead of error-red (was #dc322f)
        base09 = "#7b2fd0", -- numbers, constants: purple (was #cb4b16)
        base0A = "#b35900", -- types: orange (was #b58900)
        base0B = "#2e7d00", -- strings: green (was #859900)
        base0C = "#a0179b", -- escapes, regex, #include/#define: magenta (was #2aa198)
        base0D = "#0a5fc2", -- functions: blue (was #268bd2)
        base0E = "#c0261f", -- keywords, if/while/for: red, opposite of the blue functions (was #6c71c4)
        base0F = "#5a4636", -- brackets, commas, semicolons: plain, not magenta (was #d33682)
      },
      base_30 = {
        grey_fg = "#8a7a5e", -- comments (was #b6a99b, barely visible)
      },
    },
  },

  -- works with any theme: color names come from whatever theme is active
  hl_override = {
    -- keywords bold, so the structure shows before you even read the colors
    ["@keyword"] = { bold = true },
    ["@keyword.return"] = { bold = true },
    ["@keyword.conditional"] = { bold = true },
    ["@keyword.function"] = { bold = true },
    ["@keyword.repeat"] = { fg = "base0E", bold = true }, -- loops = keywords, not type-colored
    ["@keyword.storage"] = { bold = true },
    -- preprocessor gets its own color instead of borrowing types/functions
    ["@keyword.directive"] = { fg = "base0C" },
    ["@keyword.directive.define"] = { fg = "base0C" },
    Include = { fg = "base0C" },
    PreProc = { fg = "base0C" },
    -- comments italic
    ["@comment"] = { italic = true },
    Comment = { italic = true },
  },
}

M.ui = {
  -- borderless = solid filled picker panels (the README look)
  -- bordered   = thin borders, see-through (what you had before)
  telescope = { style = "borderless" },

  statusline = {
    theme = "default", -- default / vscode / vscode_colored / minimal
    separator_style = "default", -- default / round / block / arrow
  },

  cmp = {
    style = "default", -- default / flat_light / flat_dark / atom / atom_colored
  },
}

return M
