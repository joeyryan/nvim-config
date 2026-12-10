-- Allow deleting buffers without changing the window layout
local M = {
  "famiu/bufdelete.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>c", "<cmd>Bdelete<CR>", mode = { "n", "v" }, desc = "Close buffer" },
  },
}

return M
