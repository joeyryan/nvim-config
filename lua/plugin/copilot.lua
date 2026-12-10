local M = {
  "github/copilot.vim",
  cmd = "Copilot",
  event = "InsertEnter",
  version = "*",
  keys = {
    {
      "<leader>\\g",
      function()
        if vim.g.copilot_enabled == 1 then
          vim.cmd("Copilot disable")
          print("Copilot disabled")
        else
          vim.cmd("Copilot enable")
          print("Copilot enabled")
        end
      end,
      desc = "Toggle Copilot",
    },
  },
}

function M.init()
  vim.g.copilot_enabled = 0
end

return M
