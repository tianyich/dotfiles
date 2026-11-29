vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/folke/which-key.nvim",
}, { confirm = false })

require("catppuccin").setup({
  transparent_background = true,
  float = { transparent = true },
  integrations = { snacks = { enabled = true }, which_key = true },
  custom_highlights = function(colors)
    return {
      OilFloatNormal = { fg = colors.text, bg = colors.base },
      OilFloatBorder = { fg = colors.lavender, bg = colors.base },
      OilFloatTitle = { fg = colors.lavender, bg = colors.base, bold = true },
      OilFloatCursorLine = { bg = colors.surface0 },
    }
  end,
})
vim.cmd.colorscheme("catppuccin-mocha")

require("snacks").setup({
  dashboard = {
    enabled = true,
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
    },
    preset = {
      keys = {
        { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.picker.files()" },
        { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.picker.grep()" },
        { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
        { icon = " ", key = "e", desc = "Explorer", action = ":Oil" },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
      },
    },
  },
  picker = { enabled = true },
})
require("oil").setup({
  default_file_explorer = true,
  keymaps = { q = { "actions.close", mode = "n" } },
  float = {
    border = "rounded",
    max_width = 0.85,
    max_height = 0.80,
    win_options = {
      winblend = 0,
      cursorline = true,
      winhighlight = "Normal:OilFloatNormal,NormalNC:OilFloatNormal,FloatBorder:OilFloatBorder,FloatTitle:OilFloatTitle,CursorLine:OilFloatCursorLine",
    },
  },
})
require("flash").setup({})
require("which-key").setup({ preset = "helix", win = { no_overlap = false } })

