local map = require("user.lib").map

-- use <Space> as leader key
vim.g.mapleader = " "

map("n", "<C-j>", ":bnext<CR>")
map("n", "<C-k>", ":bprev<CR>")

map("n", "<Leader>E", ":Lexplore 20<CR>")

map("n", "<Leader>e", vim.diagnostic.open_float)
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end)
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end)
map("n", "<Leader>q", vim.diagnostic.setloclist)

map("n", "<A-k>", vim.lsp.buf.signature_help)
map("n", "<Leader>wa", vim.lsp.buf.add_workspace_folder)
map("n", "<Leader>wr", vim.lsp.buf.remove_workspace_folder)
map("n", "<Leader>wl", function()
  print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
end)
map("n", "<Leader>rn", vim.lsp.buf.rename)
map("n", "<Leader>ca", vim.lsp.buf.code_action)
map("n", "<Leader>F", function()
  vim.lsp.buf.format({ async = true })
end)

-- treesitter incremental selection
map("n", "<CR>", "van", { remap = true, desc = "Init treesitter selection" })
map("v", "<Tab>", "an", { remap = true, desc = "Increment treesitter selection" })
map("v", "<S-Tab>", "in", { remap = true, desc = "Decrement treesitter selection" })
