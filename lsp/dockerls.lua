return {
  cmd = { "docker-langserver", "--stdio" },
  filetypes = { "dockerfile", "dockercompose" },
  root_markers = {
    "Dockerfile",
    "docker-compose.yml",
    "docker-compose.yaml",
    "compose.yml",
    "compose.yaml",
    ".git",
  },
}
