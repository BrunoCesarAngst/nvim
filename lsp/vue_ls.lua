return {
  cmd = { "vue-language-server", "--stdio" },
  filetypes = { "vue" },
  root_markers = {
    "vue.config.js",
    "vue.config.ts",
    "vite.config.js",
    "vite.config.ts",
    "package.json",
    ".git",
  },
  settings = {},
}
