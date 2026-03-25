return {
    "ibhagwan/fzf-lua",
    lazy = false,
    keys = {
        {
            "<leader>ff",
            function()
                require("fzf-lua").files({ cwd = vim.fn.expand("%:p:h") })
            end,
            desc = "Find Files in cwd"
        },
        {
            "<leader>fo",
            function()
                require("fzf-lua").files({ cwd = "~/Documents/BrainDump/4 - Main Notes/" })
            end,
            desc = "Find Obsidian Files"
        },
        {
            "<leader>fc",
            function()
                require("fzf-lua").files({ cwd = "~/.config/nvim/" })
            end,
            desc = "Find config files"
        },
        {
            "<leader>fd",
            function()
                require("fzf-lua").fzf_exec("fd --type d --hidden --exclude .git . $HOME", {
                    actions = {
                        ["enter"] = {
                            desc = "change-directory",
                            fn = function(sel)
                                local dir = sel[1]
                                vim.cmd("cd " .. dir)
                                vim.schedule(function()
                                    require("fzf-lua").files({ cwd = dir })
                                end)
                            end
                        }
                    }
                })
            end,
            desc = "Find Directories"
        },
        {
            "<leader>fg",
            function()
                require("fzf-lua").lgrep_curbuf()
            end,
            desc = "FZF-lua live grep"
        },
        {
            "<leader>fb",
            function()
                require("fzf-lua").buffers()
            end,
            desc = "Manage buffers"
        },
        {
            "<leader>fx",
            function()
                require("fzf-lua").diagnostics_document()
            end,
            desc = "FZF-lua diagnostics"
        },
    },
    opts = {},
}
