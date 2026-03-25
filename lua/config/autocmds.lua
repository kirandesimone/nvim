vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('LspKeymaps', { clear = true}),
    callback = function()
        vim.keymap.set("n", "<leader>gtd", "<Cmd>lua vim.lsp.buf.definition()<CR>",
            { desc = "Goto definition" })
        vim.keymap.set("n", "<leader>gtr", "<Cmd>lua vim.lsp.buf.references()<CR>",
            { desc = "Goto reference" })
        vim.keymap.set("n", "<leader>gti", "<Cmd>lua vim.lsp.buf.implementation()<CR>",
            { desc = "Goto implementation" })
        vim.keymap.set("n", "<leader>gts", "<Cmd>lua vim.lsp.buf.document_symbol()<CR>",
            { desc = "Goto symbol" })
        vim.keymap.set("n", "<leader>lf", "<Cmd> lua vim.lsp.buf.format()<CR>",
            { desc = "LSP Format File" })
    end
})
