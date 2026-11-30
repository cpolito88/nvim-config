-- Copilot per i suggerimenti inline. Primo avvio: :Copilot auth
-- Su macOS serve "macos-option-as-alt = true" in Ghostty per le scorciatoie con Alt.
require("copilot").setup({
	panel = { enabled = false },
	suggestion = {
		enabled = true,
		auto_trigger = true,
		keymap = {
			accept = "<C-l>",
			accept_word = "<M-l>",
			accept_line = "<M-L>",
			next = "<M-]>",
			prev = "<M-[>",
			dismiss = "<C-]>",
		},
	},
	filetypes = {
		markdown = true,
		help = true,
		yaml = true,
		gitcommit = true,
	},
})
