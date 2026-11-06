return {
  { "nvim-mini/mini.icons", lazy = false, opts = {} },
  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },
  { "nvim-mini/mini.surround", keys = { "gsa", "gsd", "gsr", "gsf", "gsF", "gsh", "gsn" },
    opts = { mappings = { add = "gsa", delete = "gsd", replace = "gsr", find = "gsf", find_left = "gsF", highlight = "gsh", update_n_lines = "gsn" } } },
  { "folke/which-key.nvim", event = "VeryLazy", opts = { preset = "classic" } },
  { "lewis6991/gitsigns.nvim", event = { "BufReadPre", "BufNewFile" }, opts = {} },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({})
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          -- Missing parsers fall back to native syntax; install with :TSInstall.
          if vim.api.nvim_buf_line_count(args.buf) < 20000 then
            pcall(vim.treesitter.start, args.buf)
          end
        end,
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = { { "<leader>cf", function() require("conform").format({ async = true, lsp_format = "fallback" }) end, mode = { "n", "v" }, desc = "Format" } },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format" },
        javascript = { "prettier" }, javascriptreact = { "prettier" },
        typescript = { "prettier" }, typescriptreact = { "prettier" },
        vue = { "prettier" }, json = { "prettier" }, yaml = { "prettier" },
        markdown = { "prettier" }, css = { "prettier" }, html = { "prettier" },
        sh = { "shfmt" },
      },
      format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
    },
  },
  { "mason-org/mason.nvim", cmd = "Mason", opts = {} },
}
