-- Project management support that integrates with Telescope
local M = {
  "ahmedkhalf/project.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>fp", "<cmd>Telescope projects<CR>", desc = "Find projects" },
  },
}

function M.config()
  -- Upstream project.nvim still uses the deprecated buffer-client lookup.
  require("project_nvim.project").find_lsp_root = function()
    local ignored = require("project_nvim.config").options.ignore_lsp
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
      local filetypes = client.config.filetypes or {}
      if client.root_dir and vim.tbl_contains(filetypes, vim.bo.filetype) and not vim.tbl_contains(ignored, client.name) then
        return client.root_dir, client.name
      end
    end
  end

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
