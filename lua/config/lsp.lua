-- ===== Diagnostics UI =====
vim.diagnostic.config({
  virtual_text = true,
  update_in_insert = true,
  signs = true,
  underline = true,
  severity_sort = true,
})

-- ===== Completion (nvim-cmp) =====
local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-n>"] = cmp.mapping.select_next_item(),
    ["<C-p>"] = cmp.mapping.select_prev_item(),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "path" },
    { name = "buffer" },
    { name = "luasnip" },
  },
})

cmp.setup.filetype("rust", {
  sources = {
    { name = "nvim_lsp", keyword_length = 1, group_index = 1 },
    { name = "luasnip", group_index = 2 },
    { name = "path", group_index = 2 },
    { name = "buffer", group_index = 3 },
  },
})

-- ===== Mason (installer) =====
require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "ts_ls",
    "eslint",
    "terraformls",
    "tflint",
    "intelephense",
    "jsonls",
    "yamlls",
    "rust_analyzer",
    "taplo",
  },
  automatic_installation = true,
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

local function on_attach(_, bufnr)
  if vim.lsp.inlay_hint then
    pcall(vim.lsp.inlay_hint, bufnr, true)
  end
end

-- ===== Helper function =====
local function setup(server, opts)
  opts = opts or {}
  opts.capabilities = opts.capabilities or capabilities
  opts.on_attach = opts.on_attach or on_attach
  vim.lsp.config(server, opts)
  vim.lsp.enable(server)
end

-- ===== Servers =====
local util = require("lspconfig.util")

-- TypeScript
setup("ts_ls")

-- ESLint (monorepo-friendly)
setup("eslint", {
  settings = {
    workingDirectories = { mode = "auto" },
  },
})

-- Terraform
setup("terraformls", {
  root_dir = util.root_pattern(".terraform", "terraform.tf", "*.tf", ".git"),
  filetypes = { "terraform", "terraform-vars", "hcl" },
})

setup("tflint", {
  root_dir = util.root_pattern(".tflint.hcl", ".git"),
})

-- Rust
setup("rust_analyzer", {
	on_attach = on_attach,
	capabilities = capabilities,
	settings = {
		["rust-analyzer"] = {
			cargo = {
				allFeatures = true,
				loadOutDirsFromCheck = true,
				runBuildScripts = true,
			},
			-- Add clippy lints for Rust.
			checkOnSave = {
				allFeatures = true,
				command = "clippy",
				extraArgs = { "--no-deps" },
			},
		},
	},
})

-- TOML (Cargo.toml)
setup("taplo", {
  root_dir = util.root_pattern("Cargo.toml", ".git"),
})

-- ===== Format Rust on save =====
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.rs",
  callback = function()
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
      local caps = c.server_capabilities or {}
      if caps.documentFormattingProvider then
        vim.lsp.buf.format({ async = false })
        break
      end
    end
  end,
})

