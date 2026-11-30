require("mason").setup()
require("mason-tool-installer").setup({
	auto_update = false,
	run_on_start = true,
	ensure_installed = {
		-- LSP
		"lua-language-server",
		"ruff", -- Python: lint + format + organize imports
		"terraform-ls",
		"marksman", -- Markdown
		"jdtls", -- Java
		"yaml-language-server",
		"json-lsp",
		"bash-language-server",
		-- Formatter
		"stylua",
		"prettierd",
		"prettier",
		"shfmt",
		"sql-formatter",
	},
})

-- Server abilitati (config di default da nvim-lspconfig, override in after/lsp/<nome>.lua)
-- Fuori da Mason: tflint (Homebrew), basedpyright (`uv tool install basedpyright`)
vim.lsp.enable({
	"lua_ls",
	"basedpyright",
	"ruff",
	"terraformls",
	"tflint",
	"marksman",
	"jdtls",
	"yamlls",
	"jsonls",
	"bashls",
})

vim.diagnostic.config({
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	virtual_text = { spacing = 2, source = "if_many", prefix = "●" },
	float = { source = true },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.HINT] = " ",
			[vim.diagnostic.severity.INFO] = " ",
		},
	},
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("core_lsp", { clear = true }),
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if not client then
			return
		end
		-- Con basedpyright attivo, l'hover di ruff è ridondante
		if client.name == "ruff" then
			client.server_capabilities.hoverProvider = false
		end
		if client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end
	end,
})
