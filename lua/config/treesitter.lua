-- ~/.config/nvim/lua/config/treesitter.lua
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "lua", "vim", "vimdoc",
    "typescript", "tsx", "javascript",
    "php",
    "json", "yaml",
    "hcl", "bash",
    "markdown", "markdown_inline",
    "rust", "toml"
  },
  highlight = { enable = true },
  indent = { enable = true },
})

