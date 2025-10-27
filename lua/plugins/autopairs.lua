return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  dependencies = { "hrsh7th/nvim-cmp" }, -- for completion integration
  config = function()
    local npairs = require("nvim-autopairs")
    npairs.setup({
      check_ts = true,   -- better pairing using treesitter
      fast_wrap = {},    -- optional: <M-e> to wrap selections
    })

    -- If you're using nvim-cmp, this makes <CR> behave like IDEs:
    -- Confirm completion and also handle pairs/newlines smartly.
    local cmp_ok, cmp = pcall(require, "cmp")
    if cmp_ok then
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
  end,
}
