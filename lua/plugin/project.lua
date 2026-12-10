-- Project management support that integrates with Telescope
local M = {
  "ahmedkhalf/project.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>fp", "<cmd>Telescope projects<CR>", desc = "Find projects" },
  },
}

function M.config()
  require("project_nvim").setup({
    active = true,
    on_config_done = nil,
    manual_mode = false,
    -- detection_methods = { "pattern", "lsp" },
    detection_methods = { "lsp", "pattern" },
    patterns = {
      ".git",
      "package.json",
      "CMakeLists.txt",
      -- "build.gradle.kts",
      "Makefile",
      "*.sln",
      ">Projects",
    },
    ignore_lsp = {},
    exclude_dirs = {},
    show_hidden = false,
    silent_chdir = false,
    scope_chdir = "global",
  })
end

return M
