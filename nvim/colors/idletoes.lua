vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "idletoes"

local c = {
  bg = "#323232",
  bg_dark = "#292929",
  bg_soft = "#3c3c3c",
  fg = "#ffffff",
  fg_soft = "#eeeeec",
  muted = "#a0a0a0",
  dim = "#8f8f8f",
  line = "#535353",
  selection = "#5b5b5b",
  red = "#d25252",
  green = "#7fe173",
  yellow = "#ffc66d",
  blue = "#4099ff",
  magenta = "#f680ff",
  cyan = "#bed6ff",
  bright_red = "#f07070",
  bright_green = "#9dff91",
  bright_yellow = "#ffe48b",
  bright_blue = "#5eb7f7",
  bright_magenta = "#ff9dff",
  bright_cyan = "#dcf4ff",
  white = "#eeeeec",
}

local function hl(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg_soft, bg = c.bg_dark })
hl("FloatBorder", { fg = c.line, bg = c.bg_dark })
hl("Cursor", { fg = c.bg, bg = "#d6d6d6" })
hl("lCursor", { fg = c.bg, bg = "#d6d6d6" })
hl("TermCursor", { fg = c.bg, bg = "#d6d6d6" })

hl("Visual", { bg = c.selection })
hl("VisualNOS", { link = "Visual" })
hl("Search", { fg = c.bg, bg = c.yellow })
hl("CurSearch", { fg = c.bg, bg = c.bright_green })
hl("IncSearch", { link = "CurSearch" })
hl("MatchParen", { fg = c.fg, bg = c.line, bold = true })

hl("StatusLine", { fg = c.fg_soft, bg = c.bg_dark })
hl("StatusLineNC", { fg = c.dim, bg = c.bg })
hl("StatusLineTerm", { link = "StatusLine" })
hl("StatusLineTermNC", { link = "StatusLineNC" })
hl("TabLine", { fg = c.dim, bg = c.bg_dark })
hl("TabLineSel", { fg = c.fg, bg = c.line, bold = true })
hl("TabLineFill", { bg = c.bg_dark })

hl("WinSeparator", { fg = "#4a4a4a", bg = c.bg })
hl("VertSplit", { link = "WinSeparator" })
hl("Pmenu", { fg = c.fg_soft, bg = c.bg_dark })
hl("PmenuSel", { fg = c.fg, bg = c.line, bold = true })
hl("PmenuSbar", { bg = c.bg_soft })
hl("PmenuThumb", { bg = "#6a6a6a" })
hl("WildMenu", { link = "PmenuSel" })

hl("LineNr", { fg = "#6e6e6e" })
hl("CursorLineNr", { fg = c.fg, bold = true })
hl("CursorLine", { bg = "#3a3a3a" })
hl("ColorColumn", { bg = c.bg_soft })
hl("SignColumn", { fg = "#6e6e6e", bg = c.bg })
hl("FoldColumn", { fg = c.dim, bg = c.bg })
hl("Folded", { fg = c.cyan, bg = c.bg_soft })
hl("NonText", { fg = "#4a4a4a" })
hl("EndOfBuffer", { link = "NonText" })
hl("Whitespace", { fg = "#4a4a4a" })
hl("SpecialKey", { fg = "#4a4a4a" })

hl("Directory", { fg = c.bright_blue })
hl("Title", { fg = c.bright_blue, bold = true })
hl("Underlined", { fg = c.bright_blue, underline = true })
hl("Todo", { fg = c.bg, bg = c.yellow, bold = true })
hl("ErrorMsg", { fg = c.bright_red, bold = true })
hl("WarningMsg", { fg = c.bright_yellow })
hl("MoreMsg", { fg = c.green })
hl("Question", { fg = c.green })
hl("ModeMsg", { fg = c.fg, bold = true })
hl("MsgArea", { fg = c.fg, bg = c.bg })
hl("MsgSeparator", { fg = c.line, bg = c.bg_dark })
hl("QuickFixLine", { bg = c.bg_soft })

hl("Comment", { fg = c.dim, italic = true })
hl("Constant", { fg = c.magenta })
hl("String", { fg = c.bright_green })
hl("Character", { fg = c.bright_green })
hl("Number", { fg = c.bright_yellow })
hl("Boolean", { fg = c.yellow })
hl("Float", { fg = c.bright_yellow })
hl("Identifier", { fg = c.cyan })
hl("Function", { fg = c.bright_blue })
hl("Statement", { fg = c.magenta })
hl("Conditional", { link = "Statement" })
hl("Repeat", { link = "Statement" })
hl("Label", { link = "Statement" })
hl("Exception", { link = "Statement" })
hl("Keyword", { link = "Statement" })
hl("Operator", { fg = c.cyan })
hl("Type", { fg = c.yellow })
hl("StorageClass", { link = "Type" })
hl("Structure", { link = "Type" })
hl("Typedef", { link = "Type" })
hl("PreProc", { fg = c.bright_magenta })
hl("Include", { link = "PreProc" })
hl("Define", { link = "PreProc" })
hl("Macro", { link = "PreProc" })
hl("PreCondit", { link = "PreProc" })
hl("Special", { fg = c.bright_red })
hl("SpecialChar", { link = "Special" })
hl("Tag", { fg = c.bright_blue })
hl("Delimiter", { fg = c.muted })
hl("Error", { fg = c.bright_red, bold = true })
hl("Debug", { link = "Special" })

hl("DiffAdd", { fg = c.bright_green, bg = "#2f3d2f" })
hl("DiffChange", { fg = c.bright_yellow, bg = "#3d3a2b" })
hl("DiffDelete", { fg = c.bright_red, bg = "#3d2b2b" })
hl("DiffText", { fg = c.fg, bg = c.line })

hl("DiagnosticError", { fg = c.bright_red })
hl("DiagnosticWarn", { fg = c.bright_yellow })
hl("DiagnosticInfo", { fg = c.cyan })
hl("DiagnosticHint", { fg = c.bright_green })
hl("DiagnosticOk", { fg = c.green })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.bright_red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.bright_yellow })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.cyan })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.bright_green })
hl("DiagnosticVirtualTextError", { fg = c.bright_red })
hl("DiagnosticVirtualTextWarn", { fg = c.bright_yellow })
hl("DiagnosticVirtualTextInfo", { fg = c.cyan })
hl("DiagnosticVirtualTextHint", { fg = c.bright_green })

hl("LspReferenceText", { bg = c.bg_soft })
hl("LspReferenceRead", { bg = c.bg_soft })
hl("LspReferenceWrite", { bg = "#4a3f2c" })

hl("SpellBad", { undercurl = true, sp = c.bright_red })
hl("SpellCap", { undercurl = true, sp = c.bright_yellow })
hl("SpellRare", { undercurl = true, sp = c.bright_magenta })
hl("SpellLocal", { undercurl = true, sp = c.green })

local links = {
  ["@comment"] = "Comment",
  ["@comment.documentation"] = "Comment",
  ["@comment.error"] = "ErrorMsg",
  ["@comment.warning"] = "WarningMsg",
  ["@comment.note"] = "Todo",
  ["@comment.todo"] = "Todo",
  ["@keyword"] = "Keyword",
  ["@keyword.function"] = "Keyword",
  ["@keyword.operator"] = "Operator",
  ["@keyword.return"] = "Keyword",
  ["@conditional"] = "Conditional",
  ["@repeat"] = "Repeat",
  ["@label"] = "Label",
  ["@exception"] = "Exception",
  ["@operator"] = "Operator",
  ["@include"] = "Include",
  ["@define"] = "Define",
  ["@preproc"] = "PreProc",
  ["@macro"] = "Macro",
  ["@type"] = "Type",
  ["@type.builtin"] = "Type",
  ["@type.qualifier"] = "Type",
  ["@storageclass"] = "StorageClass",
  ["@structure"] = "Structure",
  ["@namespace"] = "@module",
  ["@identifier"] = "Identifier",
  ["@field"] = "Identifier",
  ["@property"] = "Identifier",
  ["@parameter"] = "Identifier",
  ["@variable.parameter"] = "Identifier",
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Constant",
  ["@constant.macro"] = "Macro",
  ["@boolean"] = "Boolean",
  ["@number"] = "Number",
  ["@number.float"] = "Float",
  ["@string"] = "String",
  ["@string.escape"] = "SpecialChar",
  ["@string.special"] = "SpecialChar",
  ["@string.regexp"] = "String",
  ["@character"] = "Character",
  ["@special"] = "Special",
  ["@symbol"] = "Identifier",
  ["@function"] = "Function",
  ["@function.builtin"] = "Function",
  ["@function.call"] = "Function",
  ["@function.method"] = "Function",
  ["@method"] = "Function",
  ["@constructor"] = "Type",
  ["@tag"] = "Tag",
  ["@tag.attribute"] = "Identifier",
  ["@tag.delimiter"] = "Delimiter",
  ["@punctuation"] = "Delimiter",
  ["@punctuation.bracket"] = "Delimiter",
  ["@punctuation.delimiter"] = "Delimiter",
  ["@punctuation.special"] = "SpecialChar",
  ["@delimiter"] = "Delimiter",
  ["@escape"] = "SpecialChar",
  ["@todo"] = "Todo",
  ["@note"] = "Todo",
  ["@debug"] = "Debug",
  ["@error"] = "Error",
  ["@warning"] = "WarningMsg",
  ["@markup.heading"] = "Title",
  ["@markup.link"] = "Underlined",
  ["@markup.link.url"] = "Underlined",
  ["@markup.raw"] = "String",
  ["@markup.raw.block"] = "String",
  ["@markup.quote"] = "Comment",
  ["@markup.list"] = "Special",
  ["@markup.list.checked"] = "String",
  ["@markup.list.unchecked"] = "Comment",
  ["@markup.math"] = "Number",
  ["@diff.plus"] = "DiffAdd",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.delta"] = "DiffChange",
  ["@lsp.type.class"] = "Type",
  ["@lsp.type.enum"] = "Type",
  ["@lsp.type.enumMember"] = "Constant",
  ["@lsp.type.function"] = "Function",
  ["@lsp.type.interface"] = "Type",
  ["@lsp.type.macro"] = "Macro",
  ["@lsp.type.method"] = "Function",
  ["@lsp.type.namespace"] = "Identifier",
  ["@lsp.type.parameter"] = "Identifier",
  ["@lsp.type.property"] = "Identifier",
  ["@lsp.type.struct"] = "Type",
  ["@lsp.type.type"] = "Type",
  ["@lsp.type.typeParameter"] = "Type",
}

for group, target in pairs(links) do
  hl(group, { link = target })
end

hl("@module", { fg = c.yellow, italic = true })
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.cyan })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.strikethrough", { strikethrough = true })
hl("@markup.underline", { underline = true })

local ansi = {
  "#323232", "#d25252", "#7fe173", "#ffc66d",
  "#4099ff", "#f680ff", "#bed6ff", "#eeeeec",
  "#535353", "#f07070", "#9dff91", "#ffe48b",
  "#5eb7f7", "#ff9dff", "#dcf4ff", "#ffffff",
}

for i, hex in ipairs(ansi) do
  vim.g["terminal_color_" .. (i - 1)] = hex
end
