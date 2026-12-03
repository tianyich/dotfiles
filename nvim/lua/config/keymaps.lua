local map = vim.keymap.set
local function n(lhs, rhs, desc)
  map("n", lhs, rhs, { desc = desc, silent = true })
end
n("<Esc>", "<cmd>nohlsearch<cr>", "Clear Search")
for key, direction in pairs({ h = "h", j = "j", k = "k", l = "l" }) do
  n("<C-" .. key .. ">", "<C-w>" .. direction, "Focus Window")
end
n("<S-h>", "<cmd>bprevious<cr>", "Previous Buffer")
n("<S-l>", "<cmd>bnext<cr>", "Next Buffer")
n("[b", "<cmd>bprevious<cr>", "Previous Buffer")
n("]b", "<cmd>bnext<cr>", "Next Buffer")
n("<leader>b0", "<cmd>buffer #<cr>", "Last Used Buffer")
n("<leader>bd", "<cmd>bdelete<cr>", "Delete Buffer")
n("<leader>qq", "<cmd>qa<cr>", "Quit All")
n("<leader>l", vim.pack.update, "Update Plugins")
n("<leader>n", function()
  local show = not (vim.wo.number or vim.wo.relativenumber)
  vim.wo.number = show
  vim.wo.relativenumber = show
end, "Toggle Line Numbers")
map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><Esc>", { desc = "Save File" })
map("v", "<", "<gv", { silent = true })
map("v", ">", ">gv", { silent = true })
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

n("<leader>e", "<cmd>Oil<cr>", "Explorer")
n("-", "<cmd>Oil --float<cr>", "Parent Directory (Float)")
map({ "n", "x", "o" }, "s", require("flash").jump, { desc = "Flash Jump" })
map({ "n", "x", "o" }, "S", require("flash").treesitter, { desc = "Flash Treesitter" })

local picker = Snacks.picker
n("<leader><space>", picker.files, "Find Files")
n("<leader>ff", picker.files, "Find Files")
n("<leader>/", picker.grep, "Grep")
n("<leader>sg", picker.grep, "Grep")
n("<leader>,", picker.buffers, "Buffers")
n("<leader>fr", picker.recent, "Recent Files")
n("<leader>:", picker.command_history, "Command History")
n("<leader>xx", function()
  picker.diagnostics({ severity = vim.diagnostic.severity.ERROR })
end, "Diagnostics")
n("<leader>xX", function()
  picker.diagnostics_buffer({ severity = vim.diagnostic.severity.ERROR })
end, "Buffer Diagnostics")
n("<leader>cs", picker.lsp_symbols, "Document Symbols")
n("<leader>sS", picker.lsp_workspace_symbols, "Workspace Symbols")
map({ "n", "x" }, "<leader>cf", vim.lsp.buf.format, { desc = "Format" })

-- Navigate without inserting a preview into the buffer.
map("i", "<C-n>", function()
  return vim.fn.pumvisible() == 1 and "<Down>" or "<C-n>"
end, { expr = true, desc = "Next Completion" })
map("i", "<C-p>", function()
  return vim.fn.pumvisible() == 1 and "<Up>" or "<C-p>"
end, { expr = true, desc = "Previous Completion" })

map("i", "<CR>", function()
  return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<CR>"
end, { expr = true, desc = "New Line" })

map({ "i", "s" }, "<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return vim.fn.complete_info({ "selected" }).selected == -1 and "<C-n><C-y>" or "<C-y>"
  end
  if vim.snippet.active({ direction = 1 }) then
    return "<Cmd>lua vim.snippet.jump(1)<CR>"
  end
  return "<Tab>"
end, { expr = true, desc = "Accept Completion or Jump Forward" })

map({ "i", "s" }, "<S-Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<Up>"
  end
  if vim.snippet.active({ direction = -1 }) then
    return "<Cmd>lua vim.snippet.jump(-1)<CR>"
  end
  return "<S-Tab>"
end, { expr = true, desc = "Previous Completion or Jump Back" })
