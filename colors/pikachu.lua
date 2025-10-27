-- Pikachu-inspired Neovim theme ⚡

local p = {
  bg        = "#0f1115",  bg_alt = "#151821", fg = "#f6f7f9",
  yellow    = "#FFD53D",  yellow_dim= "#E6BF2A",
  orange    = "#FFB300",  red = "#FF3B3B",
  pink      = "#FF6B81",  green = "#7ED957",
  blue      = "#4DA3FF",  cyan = "#56E0E0",
  magenta   = "#C56FFF",  comment = "#7a7f8a",
  gutter    = "#2a2f3a",  border = "#20242e", black = "#000000",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "pikachu"

local function hi(g, o) vim.api.nvim_set_hl(0, g, o) end

-- UI
hi("Normal", { fg=p.fg, bg=p.bg })
hi("NormalFloat", { fg=p.fg, bg=p.bg_alt })
hi("FloatBorder", { fg=p.yellow_dim, bg=p.bg_alt })
hi("SignColumn", { bg=p.bg })
hi("CursorLine", { bg=p.bg_alt })
hi("LineNr", { fg=p.comment, bg=p.bg })
hi("CursorLineNr", { fg=p.yellow, bold=true })
hi("VertSplit", { fg=p.border })
hi("WinSeparator", { fg=p.border })
hi("StatusLine", { fg=p.fg, bg=p.bg_alt })
hi("StatusLineNC", { fg=p.comment, bg=p.bg_alt })
hi("Pmenu", { fg=p.fg, bg=p.bg_alt })
hi("PmenuSel", { fg=p.black, bg=p.yellow })
hi("PmenuSbar", { bg=p.gutter })
hi("PmenuThumb", { bg=p.yellow_dim })
hi("Search", { fg=p.black, bg=p.yellow })
hi("IncSearch", { fg=p.black, bg=p.orange })
hi("MatchParen", { fg=p.black, bg=p.yellow, bold=true })
hi("Visual", { bg="#2e2b00" })

-- Syntax
hi("Comment", { fg=p.comment, italic=true })
hi("String", { fg=p.green })
hi("Number", { fg=p.orange })
hi("Boolean", { fg=p.orange, bold=true })
hi("Constant", { fg=p.orange })
hi("Identifier", { fg=p.fg })
hi("Function", { fg=p.yellow })
hi("Statement", { fg=p.blue })
hi("Conditional", { fg=p.blue, bold=true })
hi("Repeat", { fg=p.blue })
hi("Keyword", { fg=p.magenta, italic=true })
hi("Operator", { fg=p.fg })
hi("Type", { fg=p.cyan })
hi("Special", { fg=p.pink })
hi("Delimiter", { fg=p.fg })

-- Diagnostics
hi("DiagnosticError", { fg=p.red })
hi("DiagnosticWarn", { fg=p.orange })
hi("DiagnosticInfo", { fg=p.blue })
hi("DiagnosticHint", { fg=p.cyan })
hi("DiagnosticUnderlineError", { undercurl=true, sp=p.red })
hi("DiagnosticUnderlineWarn", { undercurl=true, sp=p.orange })
hi("DiagnosticUnderlineInfo", { undercurl=true, sp=p.blue })
hi("DiagnosticUnderlineHint", { undercurl=true, sp=p.cyan })

-- Git
hi("DiffAdd", { bg="#0f1c12" })
hi("DiffChange", { bg="#101a24" })
hi("DiffDelete", { bg="#1c1010" })
hi("DiffText", { bg="#0f2740" })

-- Treesitter defaults
hi("@function", { fg=p.yellow })
hi("@variable", { fg=p.fg })
hi("@property", { fg=p.cyan })
hi("@keyword", { fg=p.magenta, italic=true })
hi("@string", { fg=p.green })
hi("@type", { fg=p.cyan })

-- Telescope / Trouble
hi("TelescopeNormal", { fg=p.fg, bg=p.bg_alt })
hi("TelescopeBorder", { fg=p.yellow_dim, bg=p.bg_alt })
hi("TelescopeSelection", { bg="#2e2b00" })
hi("TroubleNormal", { fg=p.fg, bg=p.bg_alt })

-- Flair
hi("ErrorMsg", { fg=p.black, bg=p.red, bold=true })
hi("WarningMsg", { fg=p.black, bg=p.orange, bold=true })
hi("Title", { fg=p.yellow, bold=true })

