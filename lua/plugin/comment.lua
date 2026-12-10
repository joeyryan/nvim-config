-- Powerful plugin for commenting code
local M = {
  "numToStr/Comment.nvim",
  event = "VeryLazy",
  keys = {
    { "<leader>/", "<Plug>(comment_toggle_linewise_current)", desc = "Toggle line comment" },
    { "<leader>/", "<Plug>(comment_toggle_linewise_visual)", mode = "x", desc = "Toggle selected comments" },
  },
  opts = {
    padding = true,
    sticky = true,
    ignore = nil,
    toggler = {
      line = "gcc",
      block = "gbc",
    },
    opleader = {
      line = "gc",
      block = "gb",
    },
    extra = {
      above = "gcO",
      below = "gco",
      eol = "gcA",
    },
    mappings = {
      basic = true,
      extra = true,
    },
    pre_hook = function(...)
      local loaded, ts_comment = pcall(require, "ts_context_commentstring.integrations.comment_nvim")
      if loaded and ts_comment then
        return ts_comment.create_pre_hook()(...)
      end
    end,
    post_hook = nil,
  },
}

return M
