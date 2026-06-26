vim.api.nvim_create_user_command("ConfigReload", function()
  for _, file in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lua/**/*.lua", false, true)) do
    package.loaded[vim.fn.fnamemodify(file, ":t:r")] = nil
  end
  vim.notify("Recarregue o Neovim para aplicar mudanças estruturais.", vim.log.levels.INFO)
end, { desc = "Limpar cache de módulos Lua da config" })

vim.api.nvim_create_user_command("ConfigPath", function()
  vim.notify(vim.fn.stdpath("config"), vim.log.levels.INFO)
end, { desc = "Mostrar diretório de configuração" })
