require("nvchad.configs.lspconfig").defaults()

-- 1. configurar primero
vim.lsp.config("pyright", {
  settings = {
    pyright = {
      -- disableOrganizeImports = true,
      -- disableTaggedHints = true,
    },
    python = {
      analysis = {
        diagnosticSeverityOverrides = {
          -- https://github.com/microsoft/pyright/blob/main/docs/configuration.md#type-check-diagnostics-settings
          reportUndefinedVariable = "none",
        },
      },
    },
  },
})

vim.lsp.config("ruff", {
  init_options = {
    settings = {
      args = { "--line-length=88" },
    },
  },
})

-- 2. recién acá enableás
local servers = {
  "html",
  "cssls",
  "ts_ls",
  "astro",
  "terraformls",
  "pyright",
  "ruff",
}

vim.lsp.enable(servers)

-- Mostrar quién genera cada diagnóstico
vim.diagnostic.config {
  virtual_text = {
    source = true,
  },
}
-- read :h vim.lsp.config for changing options of lsp servers
