return {
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "catppuccin" },
    keys = function()
      local keys = {}
      for index = 1, 9 do
        keys[#keys + 1] = {
          "<leader>b" .. index,
          "<cmd>BufferLineGoToBuffer " .. index .. "<cr>",
          desc = "Go to Buffer " .. index,
        }
      end
      return keys
    end,
    opts = {
      highlights = function()
        local palette = require("catppuccin.palettes").get_palette()
        local highlights = require("catppuccin.special.bufferline").get_theme({ styles = {} })()
        for name, highlight in pairs(highlights) do
          highlight.bg = name:find("selected") and palette.surface0 or palette.base
          if name:find("separator") then highlight.fg = palette.base end
        end
        highlights.indicator_selected.fg = palette.lavender
        highlights.buffer_selected.bold = true
        return highlights
      end,
      options = {
        themable = false,
        separator_style = "thin",
        show_close_icon = false,
        mode = "buffers",
        numbers = "ordinal",
        always_show_bufferline = true,
        show_buffer_icons = true,
        diagnostics = "nvim_lsp",
        close_command = function(buf)
          Snacks.bufdelete(buf)
        end,
        right_mouse_command = function(buf)
          Snacks.bufdelete(buf)
        end,
        offsets = { { filetype = "snacks_layout_box" } },
      },
    },
  },
}
