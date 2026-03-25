--############################################################################################
-- Author: Kiran DeSimone
-- Tips: Use ':help' and then the opt you need additional info on
--
--############################################################################################

-- Basic Settings
vim.opt.number = true -- line numbers
vim.opt.relativenumber = true -- relative to current position
vim.opt.cursorline = true -- highlight current line
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.cmdheight = 1

-- Tabs
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.smartindent = true
vim.opt.autoindent = true -- copy indent from current line
vim.opt.grepprg = "rg --vimgrep" -- use ripgrep if available
vim.opt.grepformat = "%f:%l:%c:%m" -- filename, line number, column, content

-- Searching
vim.opt.ignorecase = true -- case-insensitive searching
vim.opt.smartcase = true -- case-sensitive IF we use an uppercase in search
vim.opt.hlsearch = false -- no highlighting the search
vim.opt.incsearch = true -- show matches as we type

-- Visual settings
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "120"
vim.opt.showmatch = true -- highlight matching brackets
vim.opt.matchtime = 2 -- how long to show matching brackets
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion options
vim.opt.pumheight = 10 -- popup menu
vim.opt.pumblend = 10 -- popup transparency
vim.opt.winblend = 0 -- floating window transparency
vim.opt.winborder = "rounded" -- for autocomplete window
vim.opt.conceallevel = 0 -- Dont hide markup
vim.opt.concealcursor = "" -- show markup even on cursor line
vim.opt.lazyredraw = false -- redraw while executing macros
vim.opt.redrawtime = 10000 -- timeout for syntax highlighting redraw
vim.opt.maxmempattern = 20000 -- max memory for pattern matching
vim.opt.synmaxcol = 300 -- syntax highlighting column limit

-- File handling
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true -- If we leave a file keep all undos available in buffer
vim.opt.autoread = true -- auto-reload a file if changed outside
vim.opt.autowrite = false
vim.opt.diffopt:append("vertical") -- vertical diff splits
vim.opt.diffopt:append("algorithm:patience")
vim.opt.diffopt:append("linematch:60")

-- Set undo directory and ensure it exists
local undodir = "~/.local/share/nvim/undodir" -- undo directory path
vim.opt.undodir = vim.fn.expand(undodir)
local undodir_path = vim.fn.expand(undodir)
if vim.fn.isdirectory(undodir_path) == 0 then
	vim.fn.mkdir(undodir_path, "p") -- Create folder structure if not there
end

-- Behavior
vim.opt.errorbells = false -- these are annoying
vim.opt.iskeyword:append("-") -- treat '-' as part of a word
vim.opt.path:append("**") -- search subfolders with "gf"
vim.opt.selection = "inclusive" -- includes the char the cursor is on
vim.opt.clipboard:append("unnamedplus") -- use system clipboard
vim.opt.wildmode = "longest:full,full"
vim.opt.wildignorecase = true

-- Cursor Settings

-- Folding Expressions

-- Splitting
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Netrw
-- vim.g.netrw_banner = 0
-- vim.g.netrw_liststyle = 3
-- vim.g.netrw_browse_split = 4
-- vim.g.netrw_altv = 1
-- vim.g.netrw_winsize = 20
-- vim.g.netrw_keepdir = 0
