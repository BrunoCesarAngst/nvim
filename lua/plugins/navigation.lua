return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      dashboard = { enabled = true },
      image = { enabled = false },
      lazygit = { enabled = true },
      indent = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      picker = { enabled = true },
      explorer = { enabled = true },
    },
    config = function(_, opts)
      require("snacks").setup(opts)

      -- Módulos desligados: não rodar health checks que exigem ferramentas externas
      for _, mod in ipairs({ "image" }) do
        local ok, plugin = pcall(require, "snacks." .. mod)
        if ok and plugin.meta then
          plugin.meta.health = false
        end
      end
    end,
    keys = {
      -- Arquivos e navegação (<leader>f)
      {
        "<leader>ff",
        function()
          require("snacks").picker.files()
        end,
        desc = "Buscar arquivos",
      },
      {
        "<leader>fr",
        function()
          require("snacks").picker.recent()
        end,
        desc = "Arquivos recentes",
      },
      {
        "<leader>fe",
        function()
          require("snacks").explorer()
        end,
        desc = "Explorer",
      },
      {
        "<leader>fp",
        function()
          require("snacks").picker.projects()
        end,
        desc = "Projetos",
      },

      -- Busca textual (<leader>s)
      {
        "<leader>sg",
        function()
          require("snacks").picker.grep()
        end,
        desc = "Grep no projeto",
      },
      {
        "<leader>sw",
        function()
          require("snacks").picker.grep_word()
        end,
        desc = "Grep palavra sob cursor",
      },
      {
        "<leader>sb",
        function()
          require("snacks").picker.lines()
        end,
        desc = "Buscar em buffers",
      },
      {
        "<leader>sh",
        function()
          require("snacks").picker.help()
        end,
        desc = "Ajuda",
      },
      {
        "<leader>sk",
        function()
          require("snacks").picker.keymaps()
        end,
        desc = "Keymaps",
      },

      -- Buffers (<leader>b)
      {
        "<leader>bb",
        function()
          require("snacks").picker.buffers()
        end,
        desc = "Listar buffers",
      },

      -- Git TUI (<leader>g)
      {
        "<leader>gg",
        function()
          require("snacks").lazygit()
        end,
        desc = "Lazygit",
      },

      -- Interface (<leader>u)
      {
        "<leader>uz",
        function()
          require("snacks").zen.zoom()
        end,
        desc = "Zoom buffer",
      },
    },
  },
}
