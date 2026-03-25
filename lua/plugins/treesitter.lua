return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        require("nvim-treesitter").setup(
            {
                ensure_installed = {
                    "c",
                    "cpp",
                    "lua",
                    "vim",
                    "vimdoc",
                    "query",
                    "markdown",
                    "markdown_inline",
                    "latex",
                    "Make",
                },
                sync_install = false,
                auto_install = true,
                highlight = {
                    enable = true,
                },
                indent = { enable = true },
            }
        )
    end
}
