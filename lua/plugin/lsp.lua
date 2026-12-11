-- LSP configuration using native Neovim 0.11+ APIs

-- Server list (exported for mason.lua to use)
local servers = {
  "kotlin_lsp",
  "phpactor",
  "clangd",
  "lua_ls",
  "cssls",
  "html",
  "pyright",
  "bashls",
  "jsonls",
  "yamlls",
  "marksman",
  "tailwindcss",
  "eslint",
  "angularls",
  "omnisharp",
  "terraformls",
  "rust_analyzer",
  "qmlls",
  "asm_lsp",
  -- "cmake", -- currently broken because it requires python3 version 3.13 or lower, and i have version 3.14.6
}

local function set_lsp_keymaps(event)
  local bufnr = event.buf
  -- Servers can register capabilities after attaching. Resolve providers when a key is pressed.
  local function map(key, action, desc, mode)
    vim.keymap.set(mode or "n", key, action, { buffer = bufnr, silent = true, desc = desc })
  end

  map("gD", vim.lsp.buf.declaration, "Go to declaration")
  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("K", function()
    vim.lsp.buf.hover({ max_width = 100, wrap = true, border = "single" })
  end, "Hover documentation")
  map("gl", vim.diagnostic.open_float, "Show diagnostic")
  map("gi", function()
    require("trouble").toggle(implementation_source())
  end, "Implementations in Trouble")
  map("gr", "<cmd>Trouble lsp_references toggle<CR>", "References in Trouble")

  map("<leader>aa", vim.lsp.buf.code_action, "Code action", { "n", "v" })
  map("<leader>al", vim.lsp.codelens.run, "Run code lens")
  map("<leader>ar", vim.lsp.buf.rename, "Rename symbol")
  map("<leader>ld", "<cmd>Telescope lsp_definitions<CR>", "Definitions")
  map("<leader>lh", function()
    local filter = { bufnr = bufnr }
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
  end, "Toggle inlay hints")
  map("<leader>li", function()
    require("telescope.builtin")[implementation_source()]()
  end, "Implementations")
  map("<leader>lr", "<cmd>Telescope lsp_references<CR>", "References")
  map("<leader>ls", "<cmd>Telescope lsp_document_symbols<CR>", "Document symbols")
  map("<leader>lt", "<cmd>Telescope lsp_type_definitions<CR>", "Type definitions")
  map("<leader>lw", "<cmd>Telescope lsp_workspace_symbols<CR>", "Workspace symbols")
end

local function on_attach(client, bufnr)
  ---- Disabled inlay hints by default. Uncomment below to enable inlay hints automatically ----
  -- if client.name == "rust_analyzer" and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
  --   vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
  -- end

  if client.server_capabilities.codeLensProvider then
    if vim.lsp.codelens.enable then
      vim.lsp.codelens.enable(true, { bufnr = bufnr })
    else
      vim.lsp.codelens.refresh({ bufnr = bufnr })
    end
  end
end

local function common_capabilities()
  local status_ok, blink = pcall(require, "blink.cmp")
  if status_ok then
    return blink.get_lsp_capabilities()
  end

  -- Fallback when blink is not yet loaded
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities.textDocument.completion.completionItem.snippetSupport = true
  capabilities.textDocument.completion.completionItem.resolveSupport = {
    properties = {
      "documentation",
      "detail",
      "additionalTextEdits",
    },
  }
  return capabilities
end

local function setup_lsp()
  local icons = require("core.icons")

  local default_diagnostic_config = {
    signs = {
      active = true,
      values = {
        { name = "DiagnosticSignError", text = icons.diagnostics.BoldError },
        { name = "DiagnosticSignWarn", text = icons.diagnostics.BoldWarning },
        { name = "DiagnosticSignHint", text = icons.diagnostics.BoldHint },
        { name = "DiagnosticSignInfo", text = icons.diagnostics.BoldInformation },
      },
    },
    virtual_text = false,
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
      focusable = true,
      style = "minimal",
      border = "single",
      source = "always",
      header = "",
      prefix = "",
    },
  }

  vim.diagnostic.config(default_diagnostic_config)

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true }),
    callback = set_lsp_keymaps,
  })

  -- Setup LSP for each server using native Neovim 0.11+ API
  for _, server in pairs(servers) do
    local opts = {
      on_attach = on_attach,
      capabilities = common_capabilities(),
    }

    -- Check lspsettings folder for plugin specific config and load if found
    local require_ok, settings = pcall(require, "plugin.lspsettings." .. server)
    if require_ok then
      opts = vim.tbl_deep_extend("force", settings, opts)
    end

    vim.lsp.config[server] = opts
    vim.lsp.enable(server)
  end
end

-- Plugin specs array
local M = {
  -- nvim-lspconfig for server configurations (root_dir, cmd, etc.)
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
      { "<leader>\\l", "<cmd>checkhealth vim.lsp<CR>", desc = "LSP info" },
    },
    config = setup_lsp,
  },

  -- LazyDev for Neovim Lua API completion
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {},
  },

  -- Schemastore for JSON/YAML schemas
  {
    "b0o/schemastore.nvim",
    ft = { "json", "yaml" },
  },
}

-- Attach servers list so mason.lua can access via require("plugin.lsp").servers
M.servers = servers

return M
