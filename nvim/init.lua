require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")
if vim.g.neovide then
  vim.g.neovide_padding_top = 0
  vim.g.neovide_padding_bottom = 0
  vim.g.neovide_padding_right = 0
  vim.g.neovide_padding_left = 0
  vim.o.guifont = "JetBrainsMono Nerd Font:h14"
  vim.g.neovide_macos_simple_fullscreen = true
  vim.g.neovide_remember_window_size = true
end
