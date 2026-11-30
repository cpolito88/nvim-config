require("gitsigns").setup()

-- Fork di craftzdog: overlay con hunk raggruppati (stile `git diff`).
-- I segni li mostra già gitsigns, quindi mini.diff colora solo i numeri di riga.
require("mini.diff").setup({
	view = { style = "number", overlay_style = "hunk" },
})

-- Diff side-by-side stile VSCode e history (ideale per rivedere il lavoro dell'agent)
require("codediff").setup({})

require("gitlinker").setup()
