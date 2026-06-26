return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "never" })
        end,
        desc = "Formatar buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        javascript = { "prettierd", stop_after_first = true },
        javascriptreact = { "prettierd", stop_after_first = true },
        typescript = { "prettierd", stop_after_first = true },
        typescriptreact = { "prettierd", stop_after_first = true },
        vue = { "prettierd" },
        json = { "prettierd" },
        jsonc = { "prettierd" },
        yaml = { "prettierd" },
        java = { "google_java_format" },
        markdown = { "prettierd" },
      },
      format_on_save = function(bufnr)
        if vim.bo[bufnr].filetype == "java" then
          return false
        end
        return {
          timeout_ms = 3000,
          lsp_format = "never",
        }
      end,
    },
  },
}
