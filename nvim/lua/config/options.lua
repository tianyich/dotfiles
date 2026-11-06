vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.cursorline = true
opt.wrap = true
opt.linebreak = true
opt.spelllang = "en,cjk"
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.splitbelow = true
opt.splitright = true
opt.scrolloff = 4
opt.updatetime = 250
opt.timeoutlen = 400
opt.undofile = true
opt.clipboard = "unnamedplus"
opt.completeopt = "menu,menuone,noselect"
opt.laststatus = 3
opt.hidden = true
opt.showtabline = 2
opt.showmode = false
opt.cmdheight = 0
opt.shortmess:append("W") -- Suppress the file-written message after saving.
-- Reuse tools already installed by Mason without loading a distribution.
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH
vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { current_line = true },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})
