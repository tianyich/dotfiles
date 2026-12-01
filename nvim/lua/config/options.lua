vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.cursorline = false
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
opt.swapfile = false
opt.clipboard = "unnamedplus"
opt.autocomplete = true
opt.complete = ".,w,b,u,f"
opt.completeopt = "menu,menuone,noselect,popup"
opt.laststatus = 3
local mode_names = {
  n = "NORMAL",
  i = "INSERT",
  v = "VISUAL",
  V = "VISUAL LINE",
  ["\22"] = "VISUAL BLOCK",
  s = "SELECT",
  S = "SELECT LINE",
  ["\19"] = "SELECT BLOCK",
  R = "REPLACE",
  c = "COMMAND",
  r = "PROMPT",
  t = "TERMINAL",
}
function _G.StatuslineMode()
  return mode_names[vim.api.nvim_get_mode().mode:sub(1, 1)] or "NORMAL"
end
opt.statusline = " %{v:lua.StatuslineMode()}%=%f"
opt.hidden = true
opt.showmode = false
opt.cmdheight = 0
opt.shortmess:append("W") -- Suppress the file-written message after saving.
-- Reuse tools already installed by Mason without loading a distribution.
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH
vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { current_line = true, severity = vim.diagnostic.severity.ERROR },
  underline = { severity = vim.diagnostic.severity.ERROR },
  signs = { severity = vim.diagnostic.severity.ERROR },
  float = { severity = vim.diagnostic.severity.ERROR },
  jump = { severity = vim.diagnostic.severity.ERROR },
  update_in_insert = false,
  severity_sort = true,
})
