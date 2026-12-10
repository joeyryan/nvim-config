-- Git integrations for buffers
local M = {
  "lewis6991/gitsigns.nvim",
  event = "VeryLazy",
  cmd = "Gitsigns",
}
function M.config()
  local icons = require("core.icons")
  local gitsigns = require("gitsigns")

  gitsigns.setup({
    on_attach = function(bufnr)
      local function map(key, action, desc)
        vim.keymap.set("n", key, action, { buffer = bufnr, desc = desc })
      end

      map("<leader>gR", gitsigns.reset_buffer, "Reset buffer")
      map("<leader>gd", function()
        gitsigns.diffthis("HEAD")
      end, "Diff against HEAD")
      map("<leader>gj", function()
        gitsigns.nav_hunk("next", { navigation_message = false })
      end, "Next hunk")
      map("<leader>gk", function()
        gitsigns.nav_hunk("prev", { navigation_message = false })
      end, "Previous hunk")
      map("<leader>gp", gitsigns.preview_hunk, "Preview hunk")
      map("<leader>gr", gitsigns.reset_hunk, "Reset hunk")
      map("<leader>gs", gitsigns.stage_hunk, "Stage or unstage hunk")
      map("<leader>gu", gitsigns.undo_stage_hunk, "Undo last hunk stage")
    end,
    signs = {
      add = {
        -- hl = "GitSignsAdd",
        text = icons.ui.BoldLineLeft,
        -- numhl = "GitSignsAddNr",
        -- linehl = "GitSignsAddLn",
      },
      change = {
        -- hl = "GitSignsChange",
        text = icons.ui.BoldLineLeft,
        -- numhl = "GitSignsChangeNr",
        -- linehl = "GitSignsChangeLn",
      },
      delete = {
        -- hl = "GitSignsDelete",
        -- text = icons.ui.Triangle,
        text = icons.ui.BoldLineLeft,
        -- numhl = "GitSignsDeleteNr",
        -- linehl = "GitSignsDeleteLn",
      },
      topdelete = {
        -- hl = "GitSignsDelete",
        -- text = icons.ui.Triangle,
        text = icons.ui.BoldLineLeft,
        -- numhl = "GitSignsDeleteNr",
        -- linehl = "GitSignsDeleteLn",
      },
      changedelete = {
        -- hl = "GitSignsChange",
        text = icons.ui.BoldLineLeft,
        -- numhl = "GitSignsChangeNr",
        -- linehl = "GitSignsChangeLn",
      },
    },
    watch_gitdir = {
      interval = 1000,
      follow_files = true,
    },
    attach_to_untracked = true,
    current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
    update_debounce = 200,
    max_file_length = 40000,
    preview_config = {
      border = "rounded",
      style = "minimal",
      relative = "cursor",
      row = 0,
      col = 1,
    },
  })
end

return M
