-- ~/.config/nvim/lua/plugins/init.lua
return {
  {
    "neovim/nvim-lspconfig",   -- server configs
    dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" },
    config = function()
      require("config.lsp")    -- ensure our LSP config runs after lspconfig loads
      vim.lsp.config('rust_analyzer', {
        settings = {
          ['rust-analyzer'] = {
            diagnostics = {
              enable = false;
            }
          }
        }
      })
    end,
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",    -- load it when you do mappings, not immediately
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300  -- how long to wait before showing the popup
    end,
    opts = {
      -- You can customize appearance, layout, etc.
      plugins = {
        marks = true,
        registers = true,
        presets = {
          operators = true,
          motions = true,
          text_objects = true,
          windows = true,
          nav = true,
          z = true,
          g = true,
        },
      },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Show which-key"
      },
    },
  },
  { 
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
      vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
    end,
  },
  {
    name = "amazonq",
    url = "https://github.com/awslabs/amazonq.nvim.git",
    opts = {
      ssoStartUrl = "https://view.awsapps.com/start",  -- AWS Builder ID (free tier)
      inline_suggest = true,  -- enable inline completions
    },
  },
  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" }, config = true },
  { "williamboman/mason.nvim", build = ":MasonUpdate" },          -- LSP/formatter installer
  { "williamboman/mason-lspconfig.nvim" },                        -- auto install + enable servers
  { "hrsh7th/nvim-cmp" },                                         -- completion
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "L3MON4D3/LuaSnip" },                                         -- snippets
  { "saadparwaiz1/cmp_luasnip" },
  { "folke/trouble.nvim", opts = {} },                            -- Problems panel
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },     -- modern highlight
  { "b0o/schemastore.nvim" },                                     -- JSON/YAML schemas
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } }, -- statusline
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup()

      -- Add current file
      vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end, { desc = "Harpoon add file" })

      -- Toggle quick menu (list & reorder)
      vim.keymap.set("n", "<leader>hh", function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = "Harpoon menu" })

      -- Select first 5 files quickly (Alt+1..Alt+5)
      vim.keymap.set("n", "<M-1>", function() harpoon:list():select(1) end, { desc = "Harpoon 1" })
      vim.keymap.set("n", "<M-2>", function() harpoon:list():select(2) end, { desc = "Harpoon 2" })
      vim.keymap.set("n", "<M-3>", function() harpoon:list():select(3) end, { desc = "Harpoon 3" })
      vim.keymap.set("n", "<M-4>", function() harpoon:list():select(4) end, { desc = "Harpoon 4" })
      vim.keymap.set("n", "<M-5>", function() harpoon:list():select(5) end, { desc = "Harpoon 5" })

      -- Cycle next/prev
      vim.keymap.set("n", "<M-l>", function() harpoon:list():next() end, { desc = "Harpoon next" })
      vim.keymap.set("n", "<M-h>", function() harpoon:list():prev() end, { desc = "Harpoon prev" })

      -- Remove current file from list
      vim.keymap.set("n", "<leader>hr", function() harpoon:list():remove() end, { desc = "Harpoon remove" })
    end,
  }
}

