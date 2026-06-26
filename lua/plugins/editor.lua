return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      auto_install = false,
      highlight = { enable = true },
      indent = { enable = true },
      ensure_installed = {
        "lua",
        "vim",
        "regex",
        "javascript",
        "typescript",
        "tsx",
        "vue",
        "json",
        "yaml",
        "java",
        "dockerfile",
        "markdown",
        "markdown_inline",
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
      vim.schedule(function()
        pcall(require("nvim-treesitter.install").install, { "regex" })
      end)
    end,
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      toggler = { line = "gcc", block = "gbc" },
      opleader = { line = "gC", block = "gB" },
      mappings = {
        basic = true,
        extra = false,
      },
    },
  },
}
