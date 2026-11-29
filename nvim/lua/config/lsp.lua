vim.lsp.config("lua_ls", {
  cmd = {
    "lua-language-server",
    "--logpath=" .. vim.fn.stdpath("state") .. "/lua_ls",
    "--metapath=" .. vim.fn.stdpath("cache") .. "/lua_ls/meta",
  },
  filetypes = { "lua" },
  root_markers = { { ".luarc.json", ".luarc.jsonc" }, { ".stylua.toml", "stylua.toml" }, ".git" },
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim", "Snacks" } },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "pyrightconfig.json",
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    "Pipfile",
    ".git",
  },
  before_init = function(_, config)
    for _, python in ipairs({
      (vim.env.CONDA_PREFIX or "") .. "/bin/python",
      (vim.env.VIRTUAL_ENV or "") .. "/bin/python",
      "python",
      "python3",
    }) do
      if python ~= "/bin/python" and vim.fn.executable(python) == 1 then
        config.settings.python.pythonPath = vim.fn.exepath(python)
        break
      end
    end
  end,
  settings = { python = { analysis = { extraPaths = { "." }, diagnosticMode = "openFilesOnly" } } },
})

vim.lsp.config("ruff", {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
})

local vue_plugin = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
vim.lsp.config("vtsls", {
  cmd = { "vtsls", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
  root_dir = function(buf, on_dir)
    local root = vim.fs.root(buf, {
      { "package-lock.json", "pnpm-lock.yaml", "yarn.lock", "bun.lock", "bun.lockb" },
      ".git",
    })
    local deno = vim.fs.root(buf, { "deno.json", "deno.jsonc", "deno.lock" })
    if not deno or (root and #root > #deno) then
      on_dir(root or vim.fn.getcwd())
    end
  end,
  settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = "@vue/typescript-plugin",
            location = vue_plugin,
            languages = { "vue" },
            configNamespace = "typescript",
            enableForWorkspaceTypeScriptVersions = true,
          },
        },
      },
    },
  },
})

vim.lsp.config("vue_ls", {
  cmd = { "vue-language-server", "--stdio" },
  filetypes = { "vue" },
  root_markers = { "package.json" },
  on_init = function(client)
    local function forward(result, buf, retries)
      local peer = vim.lsp.get_clients({ bufnr = buf, name = "vtsls" })[1]
      if not peer and retries > 0 then
        vim.defer_fn(function()
          forward(result, buf, retries - 1)
        end, 100)
        return
      end
      local id, command, payload = unpack(result[1])
      if not peer then
        client:notify("tsserver/response", { { id } })
        return
      end
      peer:exec_cmd({
        title = "Vue TypeScript request",
        command = "typescript.tsserverRequest",
        arguments = { command, payload },
      }, { bufnr = buf }, function(_, response)
        client:notify("tsserver/response", { { id, response and response.body } })
      end)
    end
    client.handlers["tsserver/request"] = function(_, result, ctx)
      forward(result, ctx.bufnr, 10)
    end
  end,
})

vim.lsp.config("marksman", {
  cmd = { "marksman", "server" },
  filetypes = { "markdown", "markdown.mdx" },
  root_markers = { ".marksman.toml", ".git" },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
    if client:supports_method("textDocument/completion", args.buf) then
      vim.lsp.completion.enable(true, client.id, args.buf)
      vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
      vim.opt_local.complete = "o^20,.,w,b,u,f"
    end

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map("gd", Snacks.picker.lsp_definitions, "Definition")
    map("gr", Snacks.picker.lsp_references, "References")
    map("gI", Snacks.picker.lsp_implementations, "Implementation")
    map("gy", Snacks.picker.lsp_type_definitions, "Type Definition")
    map("<leader>cr", vim.lsp.buf.rename, "Rename")
    map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
  end,
})

for _, server in ipairs({ "lua_ls", "pyright", "ruff", "vtsls", "vue_ls", "marksman" }) do
  if vim.fn.executable(vim.lsp.config[server].cmd[1]) == 1 then
    vim.lsp.enable(server)
  end
end
