local M = {
  "folke/which-key.nvim",
  event = "VeryLazy",
  keys = {
    {
      "<C-Space>",
      function()
        require("which-key").show({ keys = vim.g.mapleader })
      end,
      desc = "Show leader mappings",
    },
  },
  opts = {
    delay = 300,
    spec = {
      { "<leader>\\", group = "Settings" },
      { "<leader>a", group = "Action", mode = { "n", "v" } },
      { "<leader>d", group = "Debug" },
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      { "<leader>l", group = "LSP" },
      { "<leader>t", group = "Trouble" },
      { "<leader>v", group = "VimTeX" },
    },
    plugins = {
      marks = false,
      presets = { windows = false, nav = false, z = false },
    },
    layout = { width = { min = 20, max = 50 }, spacing = 3 },
    disable = { ft = { "TelescopePrompt" } },
  },
}

return M
