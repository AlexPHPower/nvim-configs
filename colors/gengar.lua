local p = {
  -- Core
  bg         = "#0A0A12", -- abyssal void
  bg_alt     = "#11111A", -- misty aura panels
  fg         = "#EDE9FF", -- ghostly text
  comment    = "#6C6783", -- foggy grey-violet

  -- Primaries (Gengar body / shadow)
  purple     = "#7C3FBF", -- vibrant amethyst
  purple_deep= "#5B2C82", -- deep shadow purple

  -- Ghost glows
  neon_pink  = "#FF4AC8", -- eyes / grin (Needler-like)
  neon_mag   = "#FF6DE1", -- lighter magenta pop
  spirit_blue= "#4AC7E7", -- spectral cyan-blue
  ice_cyan   = "#9BE7FF", -- pale cyan for types
  poison_grn = "#8FFFA5", -- toxic mint (strings)

  -- Utility / alerts
  red        = "#E34A6F", -- cursed red
  orange     = "#E68A00", -- warm accent if needed
  yellow     = "#E6D65B", -- pale glow (rare)

  -- UI neutrals
  steel      = "#707089",
  silver     = "#BDB8D9",
  border     = "#1A1A24",
  gutter     = "#171722",
  black      = "#000000",
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "gengar"

local function hi(g, o) vim.api.nvim_set_hl(0, g, o) end

-- ── UI ───────────────────────────────────────────────────────────────────────
hi("Normal",         { fg=p.fg,         bg=p.bg })
hi("NormalFloat",    { fg=p.fg,         bg=p.bg_alt })
hi("FloatBorder",    { fg=p.purple,     bg=p.bg_alt })
hi("SignColumn",     {                  bg=p.bg })
hi("CursorLine",     {                  bg="#121223" })
hi("LineNr",         { fg=p.steel,      bg=p.bg })
hi("CursorLineNr",   { fg=p.neon_pink,  bold=true })
hi("VertSplit",      { fg=p.border })
hi("WinSeparator",   { fg=p.border })
hi("StatusLine",     { fg=p.fg,         bg=p.bg_alt })
hi("StatusLineNC",   { fg=p.steel,      bg=p.bg_alt })
hi("Pmenu",          { fg=p.fg,         bg=p.bg_alt })
hi("PmenuSel",       { fg=p.black,      bg=p.neon_pink })
hi("PmenuSbar",      {                  bg=p.gutter })
hi("PmenuThumb",     {                  bg=p.purple })
hi("Search",         { fg=p.black,      bg=p.spirit_blue })
hi("IncSearch",      { fg=p.black,      bg=p.neon_pink })
hi("MatchParen",     { fg=p.black,      bg=p.neon_mag, bold=true })
hi("Visual",         {                  bg="#23142F" }) -- purple haze

-- Messages & Titles
hi("ErrorMsg",       { fg=p.fg,         bg=p.red,     bold=true })
hi("WarningMsg",     { fg=p.black,      bg=p.orange,  bold=true })
hi("MoreMsg",        { fg=p.spirit_blue })
hi("Title",          { fg=p.neon_pink,  bold=true })

-- ── Syntax ──────────────────────────────────────────────────────────────────
hi("Comment",        { fg=p.comment,    italic=true })
hi("String",         { fg=p.poison_grn })
hi("Number",         { fg=p.spirit_blue })
hi("Boolean",        { fg=p.spirit_blue, bold=true })
hi("Constant",       { fg=p.neon_mag })
hi("Identifier",     { fg=p.fg })
hi("Function",       { fg=p.neon_pink })
hi("Statement",      { fg=p.purple })
hi("Conditional",    { fg=p.purple,     bold=true })
hi("Repeat",         { fg=p.purple })
hi("Keyword",        { fg=p.purple,     italic=true })
hi("Operator",       { fg=p.fg })
hi("Type",           { fg=p.ice_cyan })
hi("Special",        { fg=p.neon_mag })
hi("Delimiter",      { fg=p.fg })

-- ── Diagnostics (LSP) ──────────────────────────────────────────────────────
hi("DiagnosticError",             { fg=p.red })
hi("DiagnosticWarn",              { fg=p.orange })
hi("DiagnosticInfo",              { fg=p.spirit_blue })
hi("DiagnosticHint",              { fg=p.ice_cyan })
hi("DiagnosticUnderlineError",    { undercurl=true, sp=p.red })
hi("DiagnosticUnderlineWarn",     { undercurl=true, sp=p.orange })
hi("DiagnosticUnderlineInfo",     { undercurl=true, sp=p.spirit_blue })
hi("DiagnosticUnderlineHint",     { undercurl=true, sp=p.ice_cyan })

-- ── Git / Diff ─────────────────────────────────────────────────────────────
hi("DiffAdd",    { bg="#0f1b16", fg=p.poison_grn })
hi("DiffChange", { bg="#0f1624", fg=p.spirit_blue })
hi("DiffDelete", { bg="#1b0f15", fg=p.red })
hi("DiffText",   { bg="#1a2340", fg=p.ice_cyan, bold=true })

-- ── Treesitter ─────────────────────────────────────────────────────────────
hi("@function",        { fg=p.neon_pink })
hi("@function.call",   { fg=p.neon_mag })
hi("@method",          { fg=p.neon_pink })
hi("@variable",        { fg=p.fg })
hi("@property",        { fg=p.ice_cyan })
hi("@field",           { fg=p.ice_cyan })
hi("@keyword",         { fg=p.purple,     italic=true })
hi("@keyword.return",  { fg=p.neon_pink,  italic=true })
hi("@string",          { fg=p.poison_grn })
hi("@type",            { fg=p.ice_cyan })
hi("@constant",        { fg=p.neon_mag })
hi("@number",          { fg=p.spirit_blue })
hi("@boolean",         { fg=p.spirit_blue, bold=true })
hi("@operator",        { fg=p.fg })
hi("@punctuation",     { fg=p.silver })
hi("@tag",             { fg=p.neon_pink })

-- ── Telescope / Trouble ────────────────────────────────────────────────────
hi("TelescopeNormal",    { fg=p.fg,     bg=p.bg_alt })
hi("TelescopeBorder",    { fg=p.purple, bg=p.bg_alt })
hi("TelescopeSelection", {               bg="#23142F" })
hi("TroubleNormal",      { fg=p.fg,     bg=p.bg_alt })

-- ── Lualine (fallback) ─────────────────────────────────────────────────────
hi("StatusLineTerm",     { fg=p.fg,     bg=p.bg_alt })
hi("StatusLineTermNC",   { fg=p.steel,  bg=p.bg_alt })

-- ── GitSigns ───────────────────────────────────────────────────────────────
hi("GitSignsAdd",        { fg=p.poison_grn })
hi("GitSignsChange",     { fg=p.spirit_blue })
hi("GitSignsDelete",     { fg=p.red })

-- ── File tree / directories ────────────────────────────────────────────────
hi("Directory",          { fg=p.ice_cyan })
hi("DirectoryIcon",      { fg=p.spirit_blue })
hi("NvimTreeNormal",     { fg=p.fg, bg=p.bg_alt })

-- ── WhichKey ───────────────────────────────────────────────────────────────
hi("WhichKey",           { fg=p.neon_pink })
hi("WhichKeyGroup",      { fg=p.purple })
hi("WhichKeyDesc",       { fg=p.spirit_blue })

-- ── DAP (debug) ────────────────────────────────────────────────────────────
hi("Debug",              { fg=p.neon_mag })
hi("DbgCurrent",         { bg="#1c1f26" })

-- ── LSP semantic tokens (if enabled) ───────────────────────────────────────
hi("@lsp.type.class",                 { fg=p.ice_cyan })
hi("@lsp.type.enum",                  { fg=p.ice_cyan })
hi("@lsp.type.interface",             { fg=p.ice_cyan })
hi("@lsp.type.typeParameter",         { fg=p.spirit_blue })
hi("@lsp.typemod.variable.readonly",  { fg=p.neon_mag })

-- Optional: return the palette
return p

