return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "saghen/blink.cmp" },
    config = function()
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server", "--logpath=" .. vim.fn.stdpath("state") .. "/lua_ls", "--metapath=" .. vim.fn.stdpath("cache") .. "/lua_ls/meta" },
        settings = { Lua = { runtime = { version = "LuaJIT" }, diagnostics = { globals = { "vim", "Snacks" } }, workspace = { checkThirdParty = false } } },
      })
      vim.lsp.config("pyright", {
        settings = { python = { analysis = { extraPaths = { "." } } } },
      })
      local vue_path = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
      vim.lsp.config("vtsls", {
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
        settings = { vtsls = { tsserver = { globalPlugins = {
          { name = "@vue/typescript-plugin", location = vue_path, languages = { "vue" }, configNamespace = "typescript", enableForWorkspaceTypeScriptVersions = true },
        } } } },
      })
      for _, server in ipairs({ "lua_ls", "pyright", "ruff", "vtsls", "vue_ls", "marksman" }) do
        local config = vim.lsp.config[server]
        if config and vim.fn.executable(config.cmd[1]) == 1 then
          vim.lsp.enable(server)
        end
      end
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
        callback = function(args)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
          end
          map("gd", function() Snacks.picker.lsp_definitions() end, "Definition")
          map("gr", function() Snacks.picker.lsp_references() end, "References")
          map("gI", function() Snacks.picker.lsp_implementations() end, "Implementation")
          map("gy", function() Snacks.picker.lsp_type_definitions() end, "Type Definition")
          map("K", vim.lsp.buf.hover, "Hover")
          map("<leader>cr", vim.lsp.buf.rename, "Rename")
          map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.name == "ruff" then client.server_capabilities.hoverProvider = false end
        end,
      })
    end,
  },
}
