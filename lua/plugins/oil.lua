return {
    {
        'stevearc/oil.nvim',
        ---@module 'oil'
        ---@type oil.SetupOpts
        opts = {},
        -- Optional dependencies
        dependencies = { { "nvim-mini/mini.icons", opts = {} } },
        -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
        -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
        keymaps = {
          ["-"] = function()
            require("oil.actions").parent.callback()
            vim.cmd.lcd(require("oil").get_current_dir())
          end,
          ["<CR>"] = function()
            require("oil").select(nil, function(err)
              if not err then
                local curdir = require("oil").get_current_dir()
                if curdir then
                  vim.cmd.lcd(curdir)
                end
              end
            end)
          end,
        },
        lazy = false,
        view_options = {
            show_hidden = true
        }
    }
}
