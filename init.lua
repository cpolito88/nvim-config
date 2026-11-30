-- Neovim config ispirata a "Effective Neovim setup for agentic coding towards 2027"
-- (devas.life). Nessuna distro: plugin manager nativo vim.pack (Neovim 0.12+).
vim.loader.enable()

require("core.config.options")
require("core.config.keymaps")
require("core.config.autocmds")
require("core.config.commands")
require("core.plugins")
