local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostic [Q]uickfix list" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

map("n", "<leader>term", ":sp<bar>term<cr><c-w>J:resize20<cr>", { desc = "Terminal split (20 high)" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- windows
map("n", "<leader>w|", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>w-", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>w=", "<C-w>=", { desc = "Equalize splits" })
map("n", "<leader>wx", "<cmd>close<CR>", { desc = "Close split" })

-- tabs
map("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "New tab for buffer" })
map("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Tab next" })
map("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Tab open" })
map("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Tab previous" })
map("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Tab close" })

-- buffers
map("n", "<leader>bn", "<cmd>bn<CR>", { desc = "Buffer next" })
map("n", "<leader>bp", "<cmd>bp<CR>", { desc = "Buffer previous" })
map("n", "<leader>br", "<cmd>b#<CR>", { desc = "Buffer recent" })
map("n", "<leader>bd", "<cmd>bd<CR>", { desc = "Buffer delete" })
map("n", "<leader>xa", "<cmd>%bd!<CR>", { desc = "Close all buffers" })
map("n", "<leader>.q", "<cmd>%bd!<CR><cmd>q!<CR>", { desc = "Really quit!" })

-- editing quality of life
map("v", "<", "<gv")
map("v", ">", ">gv")
