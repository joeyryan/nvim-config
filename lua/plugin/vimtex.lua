-- VimTeX for LaTeX editing
local M = {
  "lervag/vimtex",
  ft = { "tex", "latex", "bib" },
}

function M.init()
  -- VimTeX uses vim.g settings, not setup()
  vim.g.vimtex_mappings_prefix = "<Bslash>l"
  vim.g.vimtex_view_method = "zathura"
  vim.g.vimtex_compiler_method = "latexmk"
  vim.g.vimtex_syntax_enabled = 1
  vim.g.vimtex_quickfix_mode = 0
  vim.g.vimtex_compiler_autostart = 1
  vim.g.vimtex_compiler_latexmk = {
    build_dir = "build",
    continuous = 1,
    executable = "latexmk",
    options = {
      "-pdf",
      "-interaction=nonstopmode",
      "-synctex=1",
    },
  }

  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("VimtexKeymaps", { clear = true }),
    pattern = "VimtexEventInitPost",
    callback = function(event)
      if vim.fn.exists(":VimtexCompile") == 2 then
        vim.keymap.set("n", "<leader>vc", "<cmd>VimtexCompile<CR>", { buffer = event.buf, desc = "Compile LaTeX" })
      end
      if vim.fn.exists(":VimtexView") == 2 then
        vim.keymap.set("n", "<leader>vp", "<cmd>VimtexView<CR>", { buffer = event.buf, desc = "Preview LaTeX" })
      end
    end,
  })
end

return M
