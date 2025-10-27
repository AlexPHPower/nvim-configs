-- ~/.config/nvim/lua/config/keymaps.lua
local map, opts = vim.keymap.set, { silent = true }
map("n", "K", vim.lsp.buf.hover, opts)                -- Quick Documentation
map("n", "gd", vim.lsp.buf.definition, opts)
map("n", "gr", vim.lsp.buf.references, opts)
map("n", "<leader>rn", vim.lsp.buf.rename, opts)
map("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- Quick Fix / Intentions
map("n", "<leader>e", vim.diagnostic.open_float, opts)
map("n", "[d", vim.diagnostic.goto_prev, opts)
map("n", "]d", vim.diagnostic.goto_next, opts)
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", opts) -- Problems view
map("n", "<leader>xw", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", opts)
map("n", "<leader><tab>", "<C-w>p", { desc = "Toggle focus file tree <->" })
vim.keymap.set('n', '<leader>e', function() require('nvim-tree.api').tree.focus() end, { desc='Focus NvimTree' })
vim.keymap.set('n', '<leader>o', function() vim.cmd('wincmd p') end, { desc='Back to editor' })

