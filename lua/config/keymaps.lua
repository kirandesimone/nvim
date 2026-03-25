-- Buffer stuff
vim.keymap.set("n", "<leader>bn", "<Cmd>bnext<CR>", {desc = "Next buffer"})
vim.keymap.set("n", "<leader>bp", "<Cmd>bprevious<CR>", {desc = "Previous buffer"})
vim.keymap.set("n", "<leader>bk", "<Cmd>bdelete<CR>", {desc = "Kill current buffer"})

-- Diagnostics
vim.keymap.set("n", "<leader>dx", vim.diagnostic.open_float, {desc = "Inline diagnostics"})

-- Window Splitting
vim.keymap.set("n", "<leader>sv", "<Cmd>vsplit<CR>", {desc = "Split window vertically"})
vim.keymap.set("n", "<leader>sh", "<Cmd>split<CR>", {desc = "Split window horizontally"})
vim.keymap.set("n", "<A-k>", "<Cmd>resize +2<CR>", {desc = "Grow horizontal window"})
vim.keymap.set("n", "<A-j>", "<Cmd>resize -2<CR>", {desc = "Shrink horizontal window"})
vim.keymap.set("n", "<A-l>", "<Cmd>vertical resize -2<CR>", {desc = "Shrink vertical window"})
vim.keymap.set("n", "<A-h>", "<Cmd>vertical resize +2<CR>", {desc = "Grow veritcal window"})

-- Oil
vim.keymap.set("n", "<leader>-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- compile-mode
vim.keymap.set("n", "<leader>cc", "<CMD>Compile<CR>", { desc = "Compile Mode"})

-- Netrw
-- vim.keymap.set("n", "<leader>dd", "<Cmd>Lexplore %:p:h<CR>", {desc = "Open in directory of current file"})
-- vim.keymap.set("n", "<leader>da", "<Cmd>Lexplore<CR>", {desc = "Open in current working directory"})

