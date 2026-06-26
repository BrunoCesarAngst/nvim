local map = vim.keymap.set

-- Editor básico
map("n", "<C-s>", "<cmd>write<cr>", { desc = "Salvar" })
map("i", "<C-s>", "<cmd>write<cr>", { desc = "Salvar" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Fechar janela" })
map("n", "<leader>Q", "<cmd>quitall!<cr>", { desc = "Sair sem salvar" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Salvar" })

-- Buffers (<leader>b)
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Fechar buffer" })
map("n", "<leader>bn", "<cmd>bnext<cr>", { desc = "Próximo buffer" })
map("n", "<leader>bp", "<cmd>bprevious<cr>", { desc = "Buffer anterior" })

-- Janelas
map("n", "<C-h>", "<C-w>h", { desc = "Janela esquerda" })
map("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
map("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
map("n", "<C-l>", "<C-w>l", { desc = "Janela direita" })
map("n", "<leader>|", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>-", "<C-w>s", { desc = "Split horizontal" })

-- Terminal nativo
map("n", "<leader>tt", "<cmd>split | terminal<cr>", { desc = "Terminal horizontal" })
map("n", "<leader>tv", "<cmd>vsplit | terminal<cr>", { desc = "Terminal vertical" })
map("t", "<C-esc>", [[<C-\><C-n>]], { desc = "Modo normal no terminal" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Modo normal no terminal" })

-- Busca
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpar highlight de busca" })
map("n", "n", "nzz", { desc = "Próximo resultado centrado" })
map("n", "N", "Nzz", { desc = "Resultado anterior centrado" })

-- Interface (<leader>u)
map("n", "<leader>un", function()
  vim.wo.number = not vim.wo.number
  vim.wo.relativenumber = vim.wo.number
end, { desc = "Alternar numeração de linhas" })
map("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "Alternar quebra de linha" })
map("n", "<leader>ud", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Alternar diagnósticos" })
