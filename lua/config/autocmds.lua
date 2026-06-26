local augroup = vim.api.nvim_create_augroup("brunoangst", { clear = true })

-- Destacar yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.hl.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- Restaurar posição ao reabrir arquivo
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local lcount = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Criar diretórios ao salvar
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function(event)
    local file = vim.api.nvim_buf_get_name(event.buf)
    if file == "" or vim.loop.fs_stat(file) then
      return
    end
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- Resize splits ao redimensionar terminal
vim.api.nvim_create_autocmd("VimResized", {
  group = augroup,
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})
