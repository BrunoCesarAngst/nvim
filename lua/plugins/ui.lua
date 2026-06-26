return {
  {
    "echasnovski/mini.icons",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons", "echasnovski/mini.icons" },
    opts = {
      options = {
        theme = "auto",
        globalstatus = true,
        disabled_filetypes = { statusline = { "dashboard", "alpha" } },
      },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons", "echasnovski/mini.icons" },
    opts = {
      spec = {
        { "<leader>f", group = "arquivos", icon = "󰈞" },
        { "<leader>s", group = "busca", icon = "󰍉" },
        { "<leader>g", group = "git", icon = "󰊢" },
        { "<leader>c", group = "código", icon = "󰅩" },
        { "<leader>b", group = "buffers", icon = "󰓩" },
        { "<leader>t", group = "testes", icon = "󰙨" },
        { "<leader>u", group = "interface", icon = "󰘚" },
      },
    },
  },
}
