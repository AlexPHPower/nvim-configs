vim.g.mapleader = " "

require("config.options")

require("lazy").setup("plugins", {
  ui = { border = "rounded" },
  rocks = { enabled = false }, -- silence luarocks warnings
})

require("nvim-tree").setup({
  on_attach = function(bufnr)
    local api = require("nvim-tree.api")

    api.config.mappings.default_on_attach(bufnr)

    -- Add file under cursor to buffer list (no window switch)
    vim.keymap.set("n", "A", function()
      local node = api.tree.get_node_under_cursor()
      if node and node.absolute_path then
        vim.cmd("badd " .. vim.fn.fnameescape(node.absolute_path))
        vim.notify("Added to buffers: " .. node.name)
      end
    end, { buffer = bufnr, desc = "Add to buffers (no open)" })

    -- Open file but immediately hop focus back to the tree
    vim.keymap.set("n", "O", function()
      api.node.open.edit()
      vim.schedule(function() api.tree.focus() end)
    end, { buffer = bufnr, desc = "Open & stay in tree" })
  end,
})


-- load config modules
require("config.keymaps")
require("config.treesitter")
require("config.theme")
require("plugins.autopairs")
require("config.sounds")
