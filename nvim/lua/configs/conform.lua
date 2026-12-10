local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    sql = { "sql_formatter" },
    json = { "jq" },
    astro = { "prettier" },
    css = { "prettier" },
    html = { "prettier" },
    terraform = { "terraform_fmt" },
    tf = { "terraform_fmt" },
    python = { "ruff" },
  },
  formatters = {
    sql_formatter = {
      command = "sql-formatter",
      args = { "--language", "sql" },
    },
    jq = {
      command = "jq",
      args = { "." },
      stdin = true,
    },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options
