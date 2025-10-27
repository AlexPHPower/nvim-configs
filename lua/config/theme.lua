-- ~/.config/nvim/lua/config/theme.lua
vim.opt.termguicolors = true
local ok = pcall(vim.cmd.colorscheme, "gengar")
local function make_transparent()
  local groups = {
    "Normal","NormalNC","SignColumn","EndOfBuffer",
    "Folded","FoldColumn","LineNr","CursorLine","CursorColumn","ColorColumn",
    "NormalFloat","FloatBorder","Pmenu","PmenuSbar","PmenuThumb",
    "TelescopeNormal","TelescopeBorder","TroubleNormal",
    "NvimTreeNormal","NvimTreeEndOfBuffer",
    "StatusLine","StatusLineNC","TabLineFill","WinSeparator",
  }
  for _, g in ipairs(groups) do
    vim.api.nvim_set_hl(0, g, { bg = "NONE" })
  end
end

make_transparent()
vim.opt.winblend = 5
vim.opt.pumblend = 5
if not ok then
  vim.cmd.colorscheme("habamax") -- safe fallback
end

-- Lualine that matches
local ok2, lualine = pcall(require, "lualine")
if ok2 then
  lualine.setup({
    options = {
      theme = {
        normal   = { a = { fg = "#000000", bg = "#FFD53D", gui="bold" },
                     b = { fg = "#f6f7f9", bg = "#151821" },
                     c = { fg = "#f6f7f9", bg = "#0f1115" }, },
        insert   = { a = { fg = "#000000", bg = "#56E0E0", gui="bold" } },
        visual   = { a = { fg = "#000000", bg = "#C56FFF", gui="bold" } },
        replace  = { a = { fg = "#000000", bg = "#FF3B3B", gui="bold" } },
        command  = { a = { fg = "#000000", bg = "#FFB300", gui="bold" } },
        inactive = { a = { fg = "#7a7f8a", bg = "#151821" },
                     b = { fg = "#7a7f8a", bg = "#151821" },
                     c = { fg = "#7a7f8a", bg = "#0f1115" }, },
      },
    },
  })
end

