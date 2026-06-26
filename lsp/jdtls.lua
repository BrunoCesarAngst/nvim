-- Configuração mínima; a inicialização completa fica em after/ftplugin/java.lua (etapa 6).

return {
  filetypes = { "java" },
  root_markers = {
    "pom.xml",
    "build.gradle",
    "build.gradle.kts",
    "settings.gradle",
    "settings.gradle.kts",
    ".git",
  },
}
