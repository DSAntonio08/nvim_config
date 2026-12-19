-- Chiaroscuro: classical oil-painting dark theme for NvChad base46.
-- Inspired by James Sant's *Courage, Anxiety and Despair*, Rembrandt's
-- *The Night Watch*, and Henry Fuseli's *Solitude at Dawn*.
--
-- Keeps variables, fields, and punctuation calm (parchment & warm stone) on a
-- deep espresso canvas (#12100c), while separating the 5 core syntax roles with
-- desaturated oil pigments:
--   - Keywords:            Venetian rust / terracotta (#c87458, bold)
--   - Strings:             Muted Sant olive / moss    (#959e6d)
--   - Types & structs:     Muted pewter / slate       (#8c9aa6)
--   - Numbers & constants: Antique gold / ochre       (#cfa866)
--   - Functions & methods: Bright lead-white ivory    (#f0e4ce)
--   - Macros & attributes: Aged brass                 (#b89c72)
--   - Errors & deletions:  Deep crimson-sienna        (#c45c4b)

local M = {}

M.base_30 = {
  white = "#f0e4ce", -- bright ivory (active tabs, headings, current line nr)
  darker_black = "#0d0b08", -- deep recessed umber (floats, pickers, tree)
  black = "#12100c", -- primary canvas (exact Ghostty bg)
  black2 = "#1c1914", -- subtle surface (cursorline, inactive tabs, inputs)
  one_bg = "#241f19", -- elevated surface (pmenu, buttons)
  one_bg2 = "#2c251d", -- selection / subtle highlight
  one_bg3 = "#362e24", -- LSP reference highlight, subtle dividers
  grey = "#4a4236", -- line numbers, borders, scrollbar thumb
  grey_fg = "#73695b", -- comments, secondary warm stone
  grey_fg2 = "#857a6b", -- muted labels, weathered stone
  light_grey = "#9c8f7e", -- inactive tabs, paths, git status icons
  line = "#241f19", -- window separators, indent guides

  -- Desaturated oil-painting pigments (zero pink/magenta, zero neon)
  red = "#c45c4b", -- deep crimson-sienna (errors, git deletions)
  baby_pink = "#b56b54", -- warm terracotta (diffOldFile)
  pink = "#c87458", -- Venetian rust (counts, badges)
  orange = "#cc8854", -- burnished copper / raw sienna (git modified, replace)
  yellow = "#cfa866", -- antique gold / ochre (warnings, matches)
  sun = "#dcc084", -- pale gold leaf
  green = "#959e6d", -- muted Sant olive / moss (strings, git additions)
  vibrant_green = "#a8b07f", -- lighter dry olive
  blue = "#8c9aa6", -- muted pewter / slate (types, info, directories)
  nord_blue = "#cbb898", -- antique parchment (Normal mode pill)
  cyan = "#8c9aa6", -- pewter slate (Visual mode pill)
  teal = "#7e9691", -- aged verdigris / sea-slate
  purple = "#b89c72", -- aged brass (hints, macros, keys)
  dark_purple = "#cfa866", -- antique gold (Insert mode pill)

  statusline_bg = "#17140f",
  lightbg = "#241f19",
  pmenu_bg = "#b59461",
  folder_bg = "#b59461",
}

M.base_16 = {
  base00 = "#12100c", -- espresso-black canvas
  base01 = "#1c1914", -- dark umber surface
  base02 = "#2c251d", -- visual selection (exact Ghostty selection-bg)
  base03 = "#5c5449", -- dim stone (NonText, SpecialKey)
  base04 = "#857a6b", -- weathered stone
  base05 = "#cbb898", -- antique parchment (Normal fg, variables)
  base06 = "#dfd0b4", -- warm light parchment
  base07 = "#f0e4ce", -- bright ivory
  base08 = "#c45c4b", -- deep sienna (errors, exceptions)
  base09 = "#cfa866", -- antique gold (numbers, booleans, constants)
  base0A = "#8c9aa6", -- muted pewter / slate (types, structs, traits)
  base0B = "#959e6d", -- muted olive / moss (strings)
  base0C = "#b89c72", -- aged brass (attributes, macros, preprocessor, escapes)
  base0D = "#f0e4ce", -- bright ivory (functions, methods)
  base0E = "#c87458", -- Venetian rust / terracotta (keywords, control flow)
  base0F = "#857a6b", -- weathered stone (delimiters, brackets)
}

M.polish_hl = {
  defaults = {
    Comment = { fg = M.base_30.grey_fg, italic = true },
    LineNr = { fg = M.base_30.grey },
    CursorLineNr = { fg = M.base_30.white, bold = true },
    CursorLine = { bg = M.base_30.black2 },
    FloatBorder = { fg = M.base_30.grey },
    FloatTitle = { fg = M.base_30.white, bg = M.base_30.one_bg, bold = true },
    Directory = { fg = M.base_30.yellow },
    Title = { fg = M.base_30.white, bold = true },
    NonText = { fg = "#40392f" },
    SpecialKey = { fg = M.base_16.base03 },
    MatchWord = { bg = M.base_30.one_bg3, fg = M.base_30.white, bold = true },
    Search = { fg = M.base_30.black, bg = M.base_30.yellow },
    IncSearch = { fg = M.base_30.black, bg = M.base_30.orange },
    CurSearch = { fg = M.base_30.black, bg = M.base_30.white, bold = true },
    Substitute = { fg = M.base_30.black, bg = M.base_30.yellow },
    WarningMsg = { fg = M.base_30.yellow },
    ModeMsg = { fg = M.base_30.yellow },
    MoreMsg = { fg = M.base_30.green },
    Question = { fg = M.base_30.yellow },
    NvDashAscii = { fg = "#b59461" },
    NvDashButtons = { fg = M.base_30.light_grey },
    NvDashFooter = { fg = M.base_30.grey_fg, italic = true },
  },

  syntax = {
    Boolean = { fg = M.base_16.base09 },
    Character = { fg = M.base_16.base0B },
    Conditional = { fg = M.base_16.base0E, bold = true },
    Constant = { fg = M.base_16.base09 },
    Define = { fg = M.base_16.base0C },
    Delimiter = { fg = M.base_16.base0F },
    Float = { fg = M.base_16.base09 },
    Function = { fg = M.base_16.base0D },
    Identifier = { fg = M.base_16.base05 },
    Include = { fg = M.base_16.base0C },
    Keyword = { fg = M.base_16.base0E, bold = true },
    Label = { fg = M.base_16.base0E },
    Macro = { fg = M.base_16.base0C },
    Number = { fg = M.base_16.base09 },
    Operator = { fg = "#9c8f7e" },
    PreProc = { fg = M.base_16.base0C },
    Repeat = { fg = M.base_16.base0E, bold = true },
    Special = { fg = M.base_16.base0C },
    SpecialChar = { fg = M.base_16.base09 },
    Statement = { fg = M.base_16.base0E, bold = true },
    StorageClass = { fg = M.base_16.base0E, bold = true },
    String = { fg = M.base_16.base0B },
    Structure = { fg = M.base_16.base0E, bold = true },
    Tag = { fg = M.base_16.base0E },
    Todo = { fg = M.base_30.black, bg = M.base_30.yellow, bold = true },
    Type = { fg = M.base_16.base0A },
    Typedef = { fg = M.base_16.base0A },
    Variable = { fg = M.base_16.base05 },
  },

  treesitter = {
    ["@variable"] = { fg = M.base_16.base05 },
    ["@variable.builtin"] = { fg = M.base_30.orange, italic = true },
    ["@variable.parameter"] = { fg = "#d6c4a5", italic = true },
    ["@variable.member"] = { fg = "#bfa988" },
    ["@variable.member.key"] = { fg = "#bfa988" },
    ["@property"] = { fg = "#bfa988" },
    ["@module"] = { fg = "#7f909c" },

    ["@constant"] = { fg = M.base_16.base09 },
    ["@constant.builtin"] = { fg = M.base_16.base09 },
    ["@constant.macro"] = { fg = M.base_16.base09 },

    ["@string"] = { fg = M.base_16.base0B },
    ["@string.regex"] = { fg = M.base_16.base0C },
    ["@string.escape"] = { fg = M.base_16.base09 },
    ["@character"] = { fg = M.base_16.base0B },
    ["@number"] = { fg = M.base_16.base09 },
    ["@number.float"] = { fg = M.base_16.base09 },
    ["@boolean"] = { fg = M.base_16.base09 },

    ["@function"] = { fg = M.base_16.base0D },
    ["@function.builtin"] = { fg = M.base_16.base06 },
    ["@function.call"] = { fg = M.base_16.base0D },
    ["@function.method"] = { fg = M.base_16.base0D },
    ["@function.method.call"] = { fg = M.base_16.base0D },
    ["@function.macro"] = { fg = M.base_16.base0C },
    ["@constructor"] = { fg = "#9fb0bc" },

    ["@keyword"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.function"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.return"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.operator"] = { fg = M.base_16.base0E },
    ["@keyword.conditional"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.conditional.ternary"] = { fg = M.base_16.base0E },
    ["@keyword.repeat"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.storage"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.import"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.type"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.modifier"] = { fg = M.base_16.base0E, bold = true },
    ["@keyword.directive"] = { fg = M.base_16.base0C },
    ["@keyword.directive.define"] = { fg = M.base_16.base0C },
    ["@keyword.exception"] = { fg = M.base_30.red, bold = true },

    ["@operator"] = { fg = "#9c8f7e" },
    ["@punctuation.bracket"] = { fg = M.base_16.base0F },
    ["@punctuation.delimiter"] = { fg = M.base_16.base0F },
    ["@punctuation.special"] = { fg = M.base_16.base0C },

    ["@type"] = { fg = M.base_16.base0A },
    ["@type.builtin"] = { fg = M.base_16.base0A, italic = true },
    ["@type.definition"] = { fg = M.base_16.base0A },
    ["@attribute"] = { fg = M.base_16.base0C },
    ["@attribute.builtin"] = { fg = M.base_16.base0C },
    ["@tag"] = { fg = M.base_16.base0E },
    ["@tag.attribute"] = { fg = M.base_16.base09, italic = true },
    ["@tag.delimiter"] = { fg = M.base_16.base0F },

    ["@comment"] = { fg = M.base_30.grey_fg, italic = true },
    ["@comment.todo"] = { fg = M.base_30.black, bg = M.base_30.yellow, bold = true },
    ["@comment.note"] = { fg = M.base_30.black, bg = M.base_30.blue, bold = true },
    ["@comment.warning"] = { fg = M.base_30.black, bg = M.base_30.orange, bold = true },
    ["@comment.danger"] = { fg = M.base_30.black, bg = M.base_30.red, bold = true },

    ["@markup.heading"] = { fg = M.base_30.white, bold = true },
    ["@markup.raw"] = { fg = M.base_16.base0B },
    ["@markup.link"] = { fg = M.base_30.blue },
    ["@markup.link.url"] = { fg = M.base_16.base0B, underline = true },
    ["@markup.link.label"] = { fg = M.base_30.yellow },
    ["@markup.list"] = { fg = M.base_16.base0E },
    ["@error"] = { fg = M.base_30.red },
  },

  lsp = {
    DiagnosticUnderlineError = { undercurl = true, sp = M.base_30.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = M.base_30.yellow },
    DiagnosticUnderlineInfo = { undercurl = true, sp = M.base_30.blue },
    DiagnosticUnderlineHint = { undercurl = true, sp = M.base_30.purple },
    ["@lsp.type.struct"] = { fg = M.base_16.base0A },
    ["@lsp.type.enum"] = { fg = M.base_16.base0A },
    ["@lsp.type.interface"] = { fg = M.base_16.base0A },
    ["@lsp.type.typeAlias"] = { fg = M.base_16.base0A },
    ["@lsp.type.builtinType"] = { fg = M.base_16.base0A, italic = true },
    ["@lsp.type.enumMember"] = { fg = M.base_16.base09 },
    ["@lsp.type.macro"] = { fg = M.base_16.base0C },
    ["@lsp.type.namespace"] = { fg = "#7f909c" },
  },

  cmp = {
    CmpItemKindIdentifier = { fg = M.base_16.base05 },
    CmpItemKindField = { fg = "#bfa988" },
    CmpItemKindProperty = { fg = "#bfa988" },
    CmpItemKindTypeParameter = { fg = M.base_16.base0A },
    CmpItemKindSnippet = { fg = M.base_30.yellow },
  },

  statusline = {
    St_cwd_icon = { fg = M.base_30.black, bg = "#b59461" },
    St_cwd_sep = { fg = "#b59461" },
    St_pos_icon = { fg = M.base_30.black, bg = M.base_30.nord_blue },
    St_pos_sep = { fg = M.base_30.nord_blue, bg = M.base_30.lightbg },
    St_pos_text = { fg = M.base_30.nord_blue, bg = M.base_30.lightbg },
  },

  tbline = {
    TbBufOnModified = { fg = M.base_30.orange },
    TbBufOffModified = { fg = M.base_30.yellow },
    TbBufOnClose = { fg = M.base_30.grey_fg },
    TbTabOn = { fg = M.base_30.yellow, bold = true },
  },

  snacks = {
    SnacksTitle = { fg = M.base_30.black, bg = "#b59461", bold = true },
    SnacksPickerTitle = { fg = M.base_30.black, bg = "#b59461", bold = true },
    SnacksPickerPreviewTitle = { fg = M.base_30.black, bg = M.base_30.green, bold = true },
    SnacksPickerPrompt = { fg = M.base_30.yellow },
    SnacksPickerMatch = { fg = M.base_30.white, bg = M.base_30.one_bg2, bold = true },
    SnacksPickerSelected = { fg = M.base_30.yellow, bold = true },
    SnacksDashboardHeader = { fg = "#b59461" },
    SnacksDashboardIcon = { fg = "#b59461" },
    SnacksDashboardKey = { fg = M.base_30.yellow, bold = true },
    SnacksDashboardDesc = { fg = M.base_16.base05 },
    SnacksDashboardFooter = { fg = M.base_30.grey_fg, italic = true },
    SnacksDashboardSpecial = { fg = M.base_30.white },
  },

  telescope = {
    TelescopePromptTitle = { fg = M.base_30.black, bg = "#b59461", bold = true },
    TelescopePreviewTitle = { fg = M.base_30.black, bg = M.base_30.green, bold = true },
    TelescopePromptPrefix = { fg = M.base_30.yellow },
    TelescopeMatching = { fg = M.base_30.white, bg = M.base_30.one_bg2, bold = true },
  },

  whichkey = {
    WhichKey = { fg = M.base_30.yellow, bold = true },
    WhichKeySeparator = { fg = M.base_30.grey_fg },
    WhichKeyDesc = { fg = M.base_16.base05 },
    WhichKeyGroup = { fg = M.base_30.blue },
    WhichKeyValue = { fg = M.base_30.green },
  },
}

M.type = "dark"

M = require("base46").override_theme(M, "chiaroscuro")

return M
