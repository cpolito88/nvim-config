local web = { "prettierd", "prettier", stop_after_first = true }

-- Filetype formattati solo a mano (<leader>f), mai al salvataggio
local manual_only = { sql = true }

require("conform").setup({
	formatters_by_ft = {
		python = { "ruff_organize_imports", "ruff_format" },
		terraform = { "terraform_fmt" },
		["terraform-vars"] = { "terraform_fmt" },
		hcl = { "terraform_fmt" },
		sql = { "sql_formatter" },
		markdown = web,
		json = web,
		jsonc = web,
		yaml = web,
		lua = { "stylua" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		fish = { "fish_indent" },
		-- java: fallback su jdtls
	},
	default_format_opts = { lsp_format = "fallback" },
	format_on_save = function(buf)
		if vim.g.disable_autoformat or vim.b[buf].disable_autoformat or manual_only[vim.bo[buf].filetype] then
			return
		end
		return { timeout_ms = 1000 }
	end,
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
