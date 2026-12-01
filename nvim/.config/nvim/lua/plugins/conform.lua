local function format_opts(bufnr)
  if vim.bo[bufnr].filetype == "go" then
    return { lsp_format = "prefer", name = "gopls", timeout_ms = 2000 }
  end
  if vim.bo[bufnr].filetype == "rust" then
    local name = vim.lsp.get_clients({ bufnr = bufnr, name = "rust-analyzer" })[1]
        and "rust-analyzer"
      or "rust-analyzer-standalone"
    return { lsp_format = "prefer", name = name, timeout_ms = 2000 }
  end
  return { lsp_format = "fallback", timeout_ms = 2000 }
end

return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>f",
      function()
        local opts = format_opts(vim.api.nvim_get_current_buf())
        opts.async = true
        require("conform").format(opts)
      end,
      mode = { "n", "v" },
      desc = "Format buffer",
    },
  },
  init = function() vim.o.formatexpr = "v:lua.require'conform'.formatexpr()" end,
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_format" },
      rust = { "rustfmt" },
      terraform = { "terraform_fmt" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      ["*"] = { "trim_whitespace" },
    },
    format_on_save = format_opts,
  },
}
