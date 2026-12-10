-- Formats code on save
local M = {
  "stevearc/conform.nvim",
  event = "VeryLazy",
  keys = {
    {
      "<leader>af",
      function()
        require("conform").format()
      end,
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      svelte = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      htmlangular = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
      graphql = { "prettier" },
      lua = { "stylua" },
      rust = { "rustfmt", lsp_format = "fallback" },
      sh = { "shfmt" },
      python = { "black" },
    },
    format_on_save = {
      timeout_ms = 2000,
      lsp_fallback = true,
      async = false,
      quiet = false,
    },
    formatters = {
      shfmt = {
        prepend_args = { "-i", "2" },
      },
    },
  },
}

return M
