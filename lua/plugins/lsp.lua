local servers = {
  "lua_ls",
  "vtsls",
  "vue_ls",
  "eslint",
  "jsonls",
  "yamlls",
  "dockerls",
  -- Etapa 6: habilite Java quando o ambiente JDTLS estiver pronto
  -- "jdtls",
}

return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    keys = {
      { "<leader>cm", "<cmd>Mason<cr>", desc = "Gerenciador Mason" },
    },
    opts = {
      ensure_installed = {
        "stylua",
        "prettier",
        "prettierd",
        "google-java-format",
        "eslint_d",
      },
    },
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = vim.list_extend(vim.deepcopy(servers), { "jdtls" }),
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      local blink = require("blink.cmp")
      local capabilities = blink.get_lsp_capabilities and blink.get_lsp_capabilities()
        or vim.lsp.protocol.make_client_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("brunoangst-lsp", { clear = true }),
        callback = function(event)
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if not client then
            return
          end

          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
          end

          -- Código e LSP (<leader>c)
          map("n", "gd", vim.lsp.buf.definition, "Ir para definição")
          map("n", "gD", vim.lsp.buf.declaration, "Ir para declaração")
          map("n", "gr", vim.lsp.buf.references, "Referências")
          map("n", "gi", vim.lsp.buf.implementation, "Implementação")
          map("n", "gK", vim.lsp.buf.type_definition, "Definição de tipo")
          map("n", "K", vim.lsp.buf.hover, "Documentação hover")
          map("n", "<leader>cs", vim.lsp.buf.signature_help, "Assinatura")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Ações de código")
          map("n", "<leader>cr", vim.lsp.buf.rename, "Renomear símbolo")
          map("n", "<leader>cd", function()
            vim.diagnostic.open_float({ border = "rounded" })
          end, "Diagnóstico na linha")
          map("n", "[d", vim.diagnostic.goto_prev, "Diagnóstico anterior")
          map("n", "]d", vim.diagnostic.goto_next, "Próximo diagnóstico")

          if client.server_capabilities.inlayHintProvider then
            map("n", "<leader>ch", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
            end, "Alternar inlay hints")
          end
        end,
      })

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
    end,
  },
}
