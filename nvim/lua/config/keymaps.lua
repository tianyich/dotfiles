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
n("<leader>bd", function() Snacks.bufdelete() end, "Delete Buffer")
n("<leader>qq", "<cmd>qa<cr>", "Quit All")
n("<leader>l", "<cmd>Lazy<cr>", "Plugins")
map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr><Esc>", { desc = "Save File" })
map("v", "<", "<gv", { silent = true })
map("v", ">", ">gv", { silent = true })
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
