-- A few plugins to enable and configure LSP support
local M = {
  "williamboman/mason-lspconfig.nvim",
  event = { "VeryLazy" },
  keys = {
    { "<leader>\\m", "<cmd>Mason<CR>", desc = "Mason info" },
  },
  dependencies = {
    {
      "williamboman/mason.nvim",
    },
  },
}

-- Load server list from lsp.lua
M.servers = require("plugin.lsp").servers

function M.config()
  require("mason").setup({
    ui = {
      border = "rounded",
    },
  })
  require("mason-lspconfig").setup({
    ensure_installed = M.servers,
    automatic_enable = false,
  })
end

return M
