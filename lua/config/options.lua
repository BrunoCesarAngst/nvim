local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

opt.wrap = false
opt.linebreak = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

opt.splitbelow = true
opt.splitright = true

opt.undofile = true
opt.swapfile = false
opt.backup = false

opt.timeout = true
opt.timeoutlen = 300

opt.updatetime = 250
opt.completeopt = "menu,menuone,noselect"

opt.termguicolors = true
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

opt.cursorline = true
opt.confirm = true
opt.hidden = true

opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

opt.path:append("**")
