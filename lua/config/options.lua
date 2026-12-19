-- disable the swap file
vim.opt.swapfile = false

-- line numbers
vim.opt.relativenumber = true
vim.opt.number = true

-- default indentation
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- list characters
vim.opt.list = true
vim.opt.listchars = {
  eol = "↴",
  trail = "·",
  tab = ">-",
  space = "·",
}

-- search setting
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- cursor line
vim.opt.cursorline = true

-- split behavior
vim.opt.splitright = true
vim.opt.splitbelow = true

-- set updatetime
vim.opt.updatetime = 300

-- folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 5

-- completion menu
vim.opt.completeopt = { "menu", "menuone", "popup", "noselect" }
