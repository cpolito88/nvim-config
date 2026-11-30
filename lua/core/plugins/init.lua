-- Tutti i plugin in un'unica chiamata a vim.pack.add (lockfile: nvim-pack-lock.json)
local gh = function(repo)
	return "https://github.com/" .. repo
end

-- Hook post install/update (devono essere registrati prima di vim.pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	-- UI
	gh("craftzdog/solarized-osaka.nvim"),
	gh("nvim-mini/mini.icons"),
	gh("folke/snacks.nvim"),
	gh("nvim-lualine/lualine.nvim"),
	gh("b0o/incline.nvim"),
	gh("rachartier/tiny-cmdline.nvim"),
	gh("folke/which-key.nvim"),
	gh("nvim-lua/plenary.nvim"),
	gh("folke/todo-comments.nvim"),
	gh("brenoprata10/nvim-highlight-colors"),
	-- Editor
	gh("stevearc/oil.nvim"),
	gh("nvim-mini/mini.pairs"),
	-- Sintassi
	{ src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
	-- LSP / completamento / formattazione
	gh("mason-org/mason.nvim"),
	gh("WhoIsSethDaniel/mason-tool-installer.nvim"),
	gh("neovim/nvim-lspconfig"),
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
	gh("rafamadriz/friendly-snippets"),
	gh("stevearc/conform.nvim"),
	-- Git
	gh("lewis6991/gitsigns.nvim"),
	{ src = gh("craftzdog/mini.diff"), version = "feat/grouping" },
	gh("esmuellert/codediff.nvim"),
	gh("linrongbin16/gitlinker.nvim"),
	-- AI
	gh("zbirenbaum/copilot.lua"),
	gh("coder/claudecode.nvim"),
}, { confirm = false })

require("core.plugins.ui")
require("core.plugins.editor")
require("core.plugins.treesitter")
require("core.plugins.lsp")
require("core.plugins.completion")
require("core.plugins.format")
require("core.plugins.git")
require("core.plugins.ai")
require("core.plugins.keymaps")
