return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- v2 is a breaking development branch with extra dependencies.
    event = "InsertEnter",
    opts = {
      fuzzy = { implementation = "lua" },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      keymap = {
        preset = "enter",
        ["<CR>"] = { "fallback" },
        ["<Tab>"] = {
          function(cmp)
            if cmp.snippet_active() then
              return cmp.accept()
            else
              return cmp.select_and_accept()
            end
          end,
          "snippet_forward",
          "fallback",
        },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
      },
    },
  },
}
