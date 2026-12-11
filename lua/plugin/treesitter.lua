-- Language parsing tools for code highlighting, folding, indentation, etc.
local textobjects = {
  ["function.outer"] = "af",
  ["function.inner"] = "if",
  ["class.outer"] = "at",
  ["class.inner"] = "it",
  ["call.outer"] = "ac",
  ["call.inner"] = "ic",
  ["parameter.outer"] = "aa",
  ["parameter.inner"] = "ia",
  ["loop.outer"] = "al",
  ["loop.inner"] = "il",
  ["conditional.outer"] = "ai",
  ["conditional.inner"] = "ii",
  ["comment.outer"] = "a/",
  ["comment.inner"] = "i/",
  ["block.outer"] = "ab",
  ["block.inner"] = "ib",
  ["statement.outer"] = "as",
  ["scopename.inner"] = "is",
  ["attribute.outer"] = "aA",
  ["attribute.inner"] = "iA",
  ["frame.outer"] = "aF",
  ["frame.inner"] = "iF",
}

local function map_textobjects(event)
  local lang = vim.treesitter.language.get_lang(event.match)
  local ok, query = pcall(vim.treesitter.query.get, lang, "textobjects")
  if not ok or not query then
    return
  end

  -- Leave native text objects available when the language has no matching capture.
  local undo = { vim.b[event.buf].undo_ftplugin }
  for _, capture in ipairs(query.captures) do
    local key = textobjects[capture]
    if key then
      vim.keymap.set({ "x", "o" }, key, function()
        require("nvim-treesitter-textobjects.select").select_textobject("@" .. capture, "textobjects")
      end, { buffer = event.buf, desc = "Select " .. capture })
      table.insert(undo, ("silent! xunmap <buffer> %s|silent! ounmap <buffer> %s"):format(key, key))
    end
  end
  vim.b[event.buf].undo_ftplugin = table.concat(undo, "|")
end

local function enable_qml_highlighting()
  local function highlight(bufnr)
    if vim.treesitter.language.add("qmljs") then
      vim.treesitter.start(bufnr, "qmljs")
      vim.b[bufnr].undo_ftplugin = (vim.b[bufnr].undo_ftplugin or "") .. "\ncall v:lua.vim.treesitter.stop()"
    end
  end

  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("QmlHighlight", { clear = true }),
    pattern = { "qml", "qmljs" },
    callback = function(event)
      highlight(event.buf)
    end,
  })
  -- The first QML file may already be open when the parser finishes installing.
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(bufnr) and vim.treesitter.language.get_lang(vim.bo[bufnr].filetype) == "qmljs" then
      highlight(bufnr)
    end
  end
end

local M = {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPost", "BufNewFile" },
  build = ":TSUpdate",
  dependencies = {
    {
      "nvim-treesitter/nvim-treesitter-textobjects",
      event = "FileType",
      opts = { select = { lookahead = true } },
      config = function(_, opts)
        require("nvim-treesitter-textobjects").setup(opts)
        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("TreesitterTextobjectKeymaps", { clear = true }),
          callback = map_textobjects,
        })
      end,
    },
    {
      "JoosepAlviste/nvim-ts-context-commentstring",
      event = "VeryLazy",
      opts = {
        enable_autocmd = false,
      },
    },
    {
      "windwp/nvim-ts-autotag",
      event = "VeryLazy",
    },
  },
}

function M.config()
  ---@diagnostic disable-next-line: missing-fields
  local install = require("nvim-treesitter").install({
    "html",
    "lua",
    "markdown",
    "markdown_inline",
    "bash",
    "python",
    "typescript",
    "javascript",
    "c_sharp",
    "sql",
    "json",
    "tsx",
    "terraform",
    "rust",
    "qmljs",
    "c",
    "cpp",
    "yaml",
    "toml",
    "vim",
    "vimdoc",
  })
  install:await(vim.schedule_wrap(enable_qml_highlighting))
  require("nvim-treesitter").setup({
    ignore_install = {},
    sync_install = false,
    auto_install = true,
    highlight = {
      enable = true,
      disable = { "markdown" },
      additional_vim_regex_highlighting = false,
    },
    indent = { enable = true },
    autotag = { enable = true },
  })
end

return M
