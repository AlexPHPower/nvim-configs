local p = {
  -- Core UI
  bg         = "#0d0f12",  -- deep UNSC HUD black
  bg_alt     = "#12161c",  -- float/status/panels
  fg         = "#DEDEDE",  -- $White

  -- Neutrals
  steel      = "#626262",  -- $Steel
  silver     = "#B0B0B0",  -- $Silver
  white      = "#DEDEDE",  -- $White
  border     = "#1a1f26",  -- subtle separator
  gutter     = "#1a1e24",  -- sign/scrollbar
  black      = "#111111",  -- $Black
  comment    = "#89919a",  -- tuned cool gray

  -- Reds / Alerts
  red        = "#9B3332",  -- $Red
  mauve      = "#DB6766",  -- $Mauve
  salmon     = "#EE807F",  -- $Salmon

  -- Oranges / Emphasis
  orange     = "#DB8B00",  -- $Orange
  coral      = "#F8AE58",  -- $Coral
  peach      = "#FECB9C",  -- $Peach

  -- Yellows (energy/shields)
  gold       = "#B68700",  -- $Gold
  yellow     = "#E6A700",  -- $Yellow
  pale       = "#F4C75B",  -- $Pale

  -- Greens (armor/foliage)
  green      = "#90A560",  -- $Green (keep – you liked this)
  sage       = "#57741A",  -- $Sage (darker)
  olive      = "#D8EFA7",  -- $Olive (light)

  -- Teals/Cyans (Cortana/forerunner UI)
  teal       = "#31787E",  -- $Teal
  aqua       = "#4ABBC1",  -- $Aqua
  cyan       = "#91EDEC",  -- $Cyan

  -- Blues (info)
  blue       = "#325992",  -- $Blue
  cobalt     = "#5588DB",  -- $Cobalt
  sapphire   = "#97B5F5",  -- $Sapphire

  -- Purples / Covenant & Needler (reworked)
  glowPurple = "#A15BF9",  -- brighter, readable purple
  alienPink  = "#FF4AC8",  -- Needler-like hot pink
  needleCore = "#FF6DE1",  -- lighter pink for accents

  -- Earthern (diff & selections)
  brown      = "#513714",  -- $Brown
  tan        = "#AC8A6E",  -- $Tan
  khaki      = "#E0BEA2",  -- $Khaki
}

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "halo3"

local function hi(g, o) vim.api.nvim_set_hl(0, g, o) end

-- ── UI ───────────────────────────────────────────────────────────────────────
hi("Normal",         { fg=p.fg,         bg=p.bg })
hi("NormalFloat",    { fg=p.fg,         bg=p.bg_alt })
hi("FloatBorder",    { fg=p.gold,       bg=p.bg_alt })
hi("SignColumn",     {                  bg=p.bg })
hi("CursorLine",     {                  bg="#13161c" })
hi("LineNr",         { fg=p.steel,      bg=p.bg })
hi("CursorLineNr",   { fg=p.yellow,     bold=true })
hi("VertSplit",      { fg=p.border })
hi("WinSeparator",   { fg=p.border })
hi("StatusLine",     { fg=p.fg,         bg=p.bg_alt })
hi("StatusLineNC",   { fg=p.steel,      bg=p.bg_alt })
hi("Pmenu",          { fg=p.fg,         bg=p.bg_alt })
hi("PmenuSel",       { fg=p.black,      bg=p.yellow })
hi("PmenuSbar",      {                  bg=p.gutter })
hi("PmenuThumb",     {                  bg=p.gold })
hi("Search",         { fg=p.black,      bg=p.pale })
hi("IncSearch",      { fg=p.black,      bg=p.gold })
hi("MatchParen",     { fg=p.black,      bg=p.yellow, bold=true })
hi("Visual",         {                  bg="#271a2e" }) -- subtle purple haze

-- Messages & Titles
hi("ErrorMsg",       { fg=p.white,      bg=p.red,    bold=true })
hi("WarningMsg",     { fg=p.black,      bg=p.orange, bold=true })
hi("MoreMsg",        { fg=p.aqua })
hi("Title",          { fg=p.alienPink,  bold=true })

-- ── Syntax ──────────────────────────────────────────────────────────────────
hi("Comment",        { fg=p.comment,    italic=true })
hi("String",         { fg=p.green })
hi("Number",         { fg=p.orange })
hi("Boolean",        { fg=p.orange,     bold=true })
hi("Constant",       { fg=p.coral })
hi("Identifier",     { fg=p.fg })
hi("Function",       { fg=p.yellow })
hi("Statement",      { fg=p.blue })
hi("Conditional",    { fg=p.blue,       bold=true })
hi("Repeat",         { fg=p.blue })
hi("Keyword",        { fg=p.glowPurple, italic=true })
hi("Operator",       { fg=p.fg })
hi("Type",           { fg=p.cyan })
hi("Special",        { fg=p.alienPink })
hi("Delimiter",      { fg=p.fg })

-- ── Diagnostics (LSP) ──────────────────────────────────────────────────────
hi("DiagnosticError",             { fg=p.red })
hi("DiagnosticWarn",              { fg=p.orange })
hi("DiagnosticInfo",              { fg=p.cobalt })
hi("DiagnosticHint",              { fg=p.aqua })
hi("DiagnosticUnderlineError",    { undercurl=true, sp=p.red })
hi("DiagnosticUnderlineWarn",     { undercurl=true, sp=p.orange })
hi("DiagnosticUnderlineInfo",     { undercurl=true, sp=p.cobalt })
hi("DiagnosticUnderlineHint",     { undercurl=true, sp=p.aqua })

-- ── Git / Diff ─────────────────────────────────────────────────────────────
hi("DiffAdd",    { bg="#0f1a14", fg=p.olive })
hi("DiffChange", { bg="#0f1620", fg=p.sapphire })
hi("DiffDelete", { bg="#1a1111", fg=p.mauve })
hi("DiffText",   { bg="#0f2438", fg=p.cobalt, bold=true })

-- ── Treesitter ─────────────────────────────────────────────────────────────
hi("@function",       { fg=p.yellow })
hi("@function.call",  { fg=p.pale })
hi("@variable",       { fg=p.fg })
hi("@property",       { fg=p.cyan })
hi("@keyword",        { fg=p.glowPurple, italic=true })
hi("@string",         { fg=p.green })
hi("@type",           { fg=p.aqua })
hi("@constant",       { fg=p.coral })
hi("@number",         { fg=p.orange })
hi("@boolean",        { fg=p.orange, bold=true })
hi("@operator",       { fg=p.fg })
hi("@punctuation",    { fg=p.silver })
hi("@tag",            { fg=p.alienPink })

-- ── Telescope / Trouble ────────────────────────────────────────────────────
hi("TelescopeNormal",    { fg=p.fg,     bg=p.bg_alt })
hi("TelescopeBorder",    { fg=p.gold,   bg=p.bg_alt })
hi("TelescopeSelection", {               bg="#271a2e" })
hi("TroubleNormal",      { fg=p.fg,     bg=p.bg_alt })

-- ── Lualine (fallback) ─────────────────────────────────────────────────────
hi("StatusLineTerm",     { fg=p.fg,     bg=p.bg_alt })
hi("StatusLineTermNC",   { fg=p.steel,  bg=p.bg_alt })

-- ── GitSigns ───────────────────────────────────────────────────────────────
hi("GitSignsAdd",        { fg=p.green })
hi("GitSignsChange",     { fg=p.cobalt })
hi("GitSignsDelete",     { fg=p.mauve })

-- ── File tree / directories ────────────────────────────────────────────────
hi("Directory",          { fg=p.sapphire })
hi("DirectoryIcon",      { fg=p.cobalt })
hi("NvimTreeNormal",     { fg=p.fg, bg=p.bg_alt })

-- ── WhichKey ───────────────────────────────────────────────────────────────
hi("WhichKey",           { fg=p.yellow })
hi("WhichKeyGroup",      { fg=p.glowPurple })
hi("WhichKeyDesc",       { fg=p.cobalt })

-- ── DAP (debug) ────────────────────────────────────────────────────────────
hi("Debug",              { fg=p.peach })
hi("DbgCurrent",         { bg="#1c1f26" })

-- ── LSP semantic tokens (if enabled) ───────────────────────────────────────
hi("@lsp.type.class",                 { fg=p.aqua })
hi("@lsp.type.enum",                  { fg=p.aqua })
hi("@lsp.type.interface",             { fg=p.aqua })
hi("@lsp.type.typeParameter",         { fg=p.sapphire })
hi("@lsp.typemod.variable.readonly",  { fg=p.coral })

-- Optional: return the palette for plugin themers
return p

