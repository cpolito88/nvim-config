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

-- Claude Code come "IDE": Claude gira in uno split di Ghostty (non dentro Neovim,
-- così :restart non lo chiude). Nel terminale: `claude` poi `/ide` per collegarsi.
-- Claude vede file/selezione correnti e propone le modifiche come diff in Neovim.
require("claudecode").setup({
	terminal = { provider = "none" },
	track_selection = true,
	diff_opts = { layout = "vertical", open_in_new_tab = false },
})
