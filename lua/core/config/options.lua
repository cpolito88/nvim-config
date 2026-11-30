vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt

-- Generale
o.mouse = ""
o.clipboard = "unnamedplus"
o.title = true
o.autoread = true -- fondamentale: l'agent modifica i file su disco
o.swapfile = false
o.writebackup = false
o.undofile = true
o.undodir = vim.fn.expand("~/.cache/nvim/undodir")
o.updatetime = 300
o.timeoutlen = 500
o.ttimeoutlen = 0

-- Indentazione (Python usa 4 spazi via ftplugin nativo / PEP8)
o.tabstop = 2
o.shiftwidth = 2
o.softtabstop = 2
o.expandtab = true
o.smartindent = true
o.iskeyword:append("-")

-- UI
o.number = true
o.relativenumber = true
o.cursorline = true
o.wrap = false
o.scrolloff = 10
o.sidescrolloff = 8
o.signcolumn = "yes"
o.cmdheight = 0
o.laststatus = 3
o.showmode = false
o.winborder = "rounded"
o.pumheight = 10
o.pumblend = 10
o.showmatch = true
o.matchtime = 2
o.termguicolors = true
o.splitbelow = true
o.splitright = true

-- Ricerca
o.ignorecase = true
o.smartcase = true
o.path:append("**")
o.wildmode = "longest:full,full"
o.wildignore:append({ "*/node_modules/*", "*/.git/*", "*/.venv/*", "*/__pycache__/*", "*/.terraform/*", "*/target/*" })

-- Folding con treesitter
o.foldmethod = "expr"
o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
o.foldlevel = 99
o.foldlevelstart = 99

-- Nuova UI nativa per messaggi/cmdline (Neovim 0.12)
require("vim._core.ui2").enable({})
