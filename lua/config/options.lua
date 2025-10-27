vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250

-- keep context lines visible while scrolling
vim.opt.scrolloff = 5
vim.opt.sidescrolloff = 8
-- optional: center screen on jumps
vim.keymap.set("n", "zz", "zz") -- reminder

-- sensible defaults
vim.opt.expandtab = true      -- use spaces
vim.opt.tabstop = 2           -- how wide a tab *appears*
vim.opt.shiftwidth = 2        -- how many spaces to indent
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.cmd([[filetype plugin indent on]])

-- keymaps
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })

-- Center after search jumps
vim.keymap.set("n", "n", "nzzzv", { noremap = true, silent = true })
vim.keymap.set("n", "N", "Nzzzv", { noremap = true, silent = true })

-- Center after going to next/prev paragraph
vim.keymap.set("n", "}", "}zz", { noremap = true, silent = true })
vim.keymap.set("n", "{", "{zz", { noremap = true, silent = true })

-- enable mouse everywhere
vim.opt.mouse = "a"

-- map a fast toggle when you want terminal selection back
vim.keymap.set("n", "<leader>m", function()
  vim.opt.mouse = (vim.opt.mouse:get() == "" and "a" or "")
  print("mouse: " .. (vim.opt.mouse:get() == "" and "OFF" or "ON"))
end, { desc = "Toggle mouse" })

-- Neovide niceties
if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font:h14"
  vim.g.neovide_cursor_animation_length = 0.05
  vim.g.neovide_opacity = 0.50

  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  
  -- Optional tweaks
  vim.g.neovide_background_image_blur_amount_x = 2.0
  vim.g.neovide_background_image_blur_amount_y = 2.0
end

-- Bootstrap lazy.nvim (official installation snippet)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { "Failed to clone lazy.nvim:\n", "ErrorMsg" }, { out, "WarningMsg" } }, true, {})
  end
end
vim.opt.rtp:prepend(lazypath)


