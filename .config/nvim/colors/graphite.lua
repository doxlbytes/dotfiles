-- Graphite.nvim
-- Minimal monochrome colorscheme

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "graphite"

local c = {
  bg = "#171A1C",
  bg_deep = "#111315",

  surface = "#1E2224",
  surface_raised = "#262B2D",
  surface_elevated = "#2D3335",

  border_subtle = "#353B3D",
  border = "#454D50",

  hover = "#303638",
  active = "#3A4244",

  muted = "#858E8C",
  secondary = "#A6AEAB",
  text = "#E1E5E2",

  white = "#FFFFFF",
  black = "#000000",
}

local hl = vim.api.nvim_set_hl

local function set(group, opts)
  hl(0, group, opts)
end

local function link(group, target)
  set(group, { link = target })
end

-- Editor
set("Normal", { fg = c.text, bg = c.bg })
set("NormalNC", { fg = c.text, bg = c.bg })
set("NormalFloat", { fg = c.text, bg = c.surface })
set("FloatBorder", { fg = c.border, bg = c.surface })
set("FloatTitle", { fg = c.text, bg = c.surface, bold = true })

set("Cursor", { fg = c.bg, bg = c.text })
set("CursorLine", { bg = c.surface })
set("CursorColumn", { bg = c.surface })
set("ColorColumn", { bg = c.surface })

set("LineNr", { fg = c.muted })
set("CursorLineNr", { fg = c.text, bold = true })
set("SignColumn", { fg = c.muted, bg = c.bg })

set("Visual", { bg = c.active })
set("VisualNOS", { bg = c.active })
set("Search", { fg = c.text, bg = c.border })
set("IncSearch", { fg = c.bg, bg = c.secondary })
set("CurSearch", { fg = c.bg, bg = c.text })

set("MatchParen", { fg = c.text, bg = c.active, bold = true })
set("Whitespace", { fg = c.border_subtle })
set("NonText", { fg = c.border_subtle })
set("SpecialKey", { fg = c.muted })

-- Window separators
set("WinSeparator", { fg = c.border_subtle, bg = c.bg })
set("VertSplit", { fg = c.border_subtle, bg = c.bg })

-- Popup menu
set("Pmenu", { fg = c.text, bg = c.surface })
set("PmenuSel", { fg = c.text, bg = c.active, bold = true })
set("PmenuSbar", { bg = c.surface_raised })
set("PmenuThumb", { bg = c.muted })

-- Command line
set("StatusLine", { fg = c.text, bg = c.surface })
set("StatusLineNC", { fg = c.muted, bg = c.bg })
set("TabLine", { fg = c.muted, bg = c.bg })
set("TabLineFill", { bg = c.bg })
set("TabLineSel", { fg = c.text, bg = c.surface, bold = true })

set("Title", { fg = c.text, bold = true })
set("Directory", { fg = c.secondary })
set("Question", { fg = c.secondary })
set("MoreMsg", { fg = c.secondary })
set("ModeMsg", { fg = c.text })
set("MsgArea", { fg = c.text, bg = c.bg })
set("ErrorMsg", { fg = c.text, bg = c.surface, bold = true })
set("WarningMsg", { fg = c.secondary })

-- Syntax
set("Comment", { fg = c.muted, italic = true })

set("Constant", { fg = c.secondary })
set("String", { fg = c.secondary })
set("Character", { fg = c.secondary })
set("Number", { fg = c.text })
set("Boolean", { fg = c.text, bold = true })
set("Float", { fg = c.text })

set("Identifier", { fg = c.text })
set("Function", { fg = c.text, bold = true })

set("Statement", { fg = c.text })
set("Conditional", { fg = c.text })
set("Repeat", { fg = c.text })
set("Label", { fg = c.secondary })
set("Operator", { fg = c.secondary })
set("Keyword", { fg = c.text, bold = true })
set("Exception", { fg = c.text })

set("PreProc", { fg = c.secondary })
set("Include", { fg = c.secondary })
set("Define", { fg = c.secondary })
set("Macro", { fg = c.secondary })

set("Type", { fg = c.secondary })
set("StorageClass", { fg = c.text })
set("Structure", { fg = c.secondary })
set("Typedef", { fg = c.secondary })

set("Special", { fg = c.secondary })
set("SpecialChar", { fg = c.secondary })
set("Delimiter", { fg = c.secondary })
set("SpecialComment", { fg = c.muted, italic = true })
set("Debug", { fg = c.secondary })

set("Underlined", { underline = true })
set("Bold", { bold = true })
set("Italic", { italic = true })
set("Todo", { fg = c.text, bg = c.surface_raised, bold = true })

-- Treesitter
local treesitter = {
  ["@variable"] = "Identifier",
  ["@variable.builtin"] = "Special",
  ["@variable.parameter"] = "Identifier",
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Constant",
  ["@module"] = "Include",
  ["@label"] = "Label",

  ["@function"] = "Function",
  ["@function.call"] = "Function",
  ["@function.method"] = "Function",
  ["@function.builtin"] = "Special",
  ["@constructor"] = "Type",

  ["@keyword"] = "Keyword",
  ["@keyword.function"] = "Keyword",
  ["@keyword.return"] = "Keyword",
  ["@keyword.operator"] = "Operator",
  ["@operator"] = "Operator",

  ["@type"] = "Type",
  ["@type.builtin"] = "Type",
  ["@attribute"] = "PreProc",
  ["@property"] = "Identifier",

  ["@string"] = "String",
  ["@string.escape"] = "SpecialChar",
  ["@character"] = "Character",
  ["@number"] = "Number",
  ["@boolean"] = "Boolean",

  ["@comment"] = "Comment",
  ["@punctuation"] = "Delimiter",
  ["@punctuation.bracket"] = "Delimiter",
  ["@punctuation.delimiter"] = "Delimiter",
}

for group, target in pairs(treesitter) do
  link(group, target)
end

-- Diagnostics
set("DiagnosticError", { fg = c.text, undercurl = true })
set("DiagnosticWarn", { fg = c.secondary, undercurl = true })
set("DiagnosticInfo", { fg = c.secondary })
set("DiagnosticHint", { fg = c.muted })

set("DiagnosticSignError", { fg = c.text })
set("DiagnosticSignWarn", { fg = c.secondary })
set("DiagnosticSignInfo", { fg = c.secondary })
set("DiagnosticSignHint", { fg = c.muted })

set("DiagnosticVirtualTextError", { fg = c.secondary, bg = c.surface })
set("DiagnosticVirtualTextWarn", { fg = c.secondary, bg = c.surface })
set("DiagnosticVirtualTextInfo", { fg = c.muted, bg = c.surface })
set("DiagnosticVirtualTextHint", { fg = c.muted, bg = c.surface })

-- Git
set("DiffAdd", { fg = c.secondary, bg = c.surface })
set("DiffChange", { fg = c.text, bg = c.surface })
set("DiffDelete", { fg = c.muted, bg = c.surface })
set("DiffText", { fg = c.text, bg = c.active, bold = true })

set("Added", { fg = c.secondary })
set("Changed", { fg = c.text })
set("Removed", { fg = c.muted })

-- Folding
set("Folded", { fg = c.secondary, bg = c.surface })
set("FoldColumn", { fg = c.muted, bg = c.bg })

-- LSP
set("LspReferenceText", { bg = c.surface_raised })
set("LspReferenceRead", { bg = c.surface_raised })
set("LspReferenceWrite", { bg = c.active })

set("InlayHint", { fg = c.muted, bg = c.surface })
set("LspCodeLens", { fg = c.muted })

-- Snacks / LazyVim UI
set("SnacksNormal", { fg = c.text, bg = c.surface })
set("SnacksNormalNC", { fg = c.text, bg = c.surface })
set("SnacksPicker", { fg = c.text, bg = c.surface })
set("SnacksPickerBorder", { fg = c.border, bg = c.surface })
set("SnacksPickerTitle", { fg = c.text, bg = c.surface, bold = true })

-- Indent guides
set("IblIndent", { fg = c.border_subtle })
set("IblScope", { fg = c.muted })

-- Selection and notifications
set("NotifyBackground", { bg = c.surface })
set("WhichKeyFloat", { bg = c.surface })
set("WhichKeyBorder", { fg = c.border, bg = c.surface })
