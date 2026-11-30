require("blink.cmp").setup({
	keymap = { preset = "enter" },
	appearance = { nerd_font_variant = "mono" },
	completion = {
		accept = { auto_brackets = { enabled = true } },
		documentation = { auto_show = true, auto_show_delay_ms = 200 },
		ghost_text = { enabled = false }, -- l'inline lo fa Copilot
		list = { selection = { preselect = true, auto_insert = false } },
	},
	signature = { enabled = true },
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	cmdline = {
		enabled = true,
		keymap = { preset = "cmdline" },
		completion = { menu = { auto_show = true } },
		sources = function()
			return vim.fn.getcmdtype() == ":" and { "cmdline" } or {}
		end,
	},
	fuzzy = { implementation = "prefer_rust_with_warning" },
})

vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
