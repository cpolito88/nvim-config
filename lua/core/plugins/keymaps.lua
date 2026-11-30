-- Keymap che dipendono dai plugin (caricato per ultimo)
local map = vim.keymap.set
local P = Snacks.picker

-- Picker
map("n", ";f", function()
	P.files()
end, { desc = "Trova file" })
map("n", ";r", function()
	P.grep()
end, { desc = "Live grep" })
map("n", ";;", function()
	P.resume()
end, { desc = "Riapri ultimo picker" })
map("n", "\\\\", function()
	P.buffers()
end, { desc = "Buffer aperti" })
map("n", ";e", function()
	P.diagnostics()
end, { desc = "Diagnostica" })
map("n", ";n", function()
	Snacks.notifier.show_history()
end, { desc = "Storico notifiche" })
map("n", ";h", function()
	P.git_diff()
end, { desc = "Hunk git" })
map("n", ";s", function()
	P.lsp_symbols()
end, { desc = "Simboli documento" })
map("n", ";t", function()
	P.todo_comments()
end, { desc = "TODO" })
map("n", ";k", function()
	P.keymaps()
end, { desc = "Keymap" })
map("n", ";g", function()
	Snacks.lazygit()
end, { desc = "Lazygit" })

-- Explorer
map("n", "sf", function()
	require("oil").open_float(nil, { preview = {} })
end, { desc = "Esplora file (oil)" })

-- LSP (buffer-local, attivate quando un server si aggancia)
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("core_lsp_keymaps", { clear = true }),
	callback = function(ev)
		local function bmap(mode, lhs, rhs, desc)
			map(mode, lhs, rhs, { buffer = ev.buf, desc = desc, nowait = true })
		end
		bmap("n", "gd", P.lsp_definitions, "Definizione")
		bmap("n", "gD", P.lsp_declarations, "Dichiarazione")
		bmap("n", "gy", P.lsp_type_definitions, "Definizione tipo")
		bmap("n", "gr", P.lsp_references, "Riferimenti")
		bmap("n", "gI", P.lsp_implementations, "Implementazioni")
		bmap("n", ";c", P.lsp_incoming_calls, "Chiamate in ingresso")
		bmap("n", "gK", vim.lsp.buf.signature_help, "Signature help")
		bmap("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
		bmap({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
		bmap("n", "<leader>cr", vim.lsp.buf.rename, "Rinomina simbolo")
		bmap("n", "<leader>cR", function()
			Snacks.rename.rename_file()
		end, "Rinomina file (aggiorna import)")
		bmap("n", "<leader>cl", "<cmd>checkhealth vim.lsp<cr>", "Info LSP")
	end,
})

map({ "n", "x" }, "<leader>f", function()
	require("conform").format({ async = true })
end, { desc = "Formatta" })

-- Git
local gs = require("gitsigns")
map("n", "<leader>gb", function()
	gs.blame_line({ full = true })
end, { desc = "Blame riga" })
map("n", "<leader>gB", gs.blame, { desc = "Blame buffer" })
map({ "n", "x" }, "<leader>go", function()
	Snacks.gitbrowse()
end, { desc = "Apri su GitHub" })
map("n", "<leader>gs", gs.stage_buffer, { desc = "Stage buffer" })
map({ "n", "x" }, "<leader>gh", gs.stage_hunk, { desc = "Stage/unstage hunk" })
map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset hunk" })
map("n", "<leader>gd", function()
	MiniDiff.toggle_overlay(0)
end, { desc = "Toggle overlay diff" })
map("n", "]c", function()
	if vim.wo.diff then
		vim.cmd.normal({ "]c", bang = true })
	else
		gs.nav_hunk("next")
	end
end, { desc = "Hunk successivo" })
map("n", "[c", function()
	if vim.wo.diff then
		vim.cmd.normal({ "[c", bang = true })
	else
		gs.nav_hunk("prev")
	end
end, { desc = "Hunk precedente" })
map("n", "<leader>dv", "<cmd>CodeDiff<cr>", { desc = "Diff view (modifiche locali)" })
map("n", "<leader>dh", "<cmd>CodeDiff history %<cr>", { desc = "History del file" })
map("n", "<leader>dH", "<cmd>CodeDiff history<cr>", { desc = "History del repo" })
map("x", "<leader>dh", ":CodeDiff history<cr>", { desc = "History delle righe selezionate" })

-- Claude Code (claudecode.nvim)
map("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", { desc = "Aggiungi buffer al contesto di Claude" })
map("x", "<leader>as", "<cmd>ClaudeCodeSend<cr>", { desc = "Invia selezione a Claude" })
map("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Accetta diff di Claude" })
map("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Rifiuta diff di Claude" })
map("n", "<leader>aD", "<cmd>ClaudeCodeCloseAllDiffs<cr>", { desc = "Chiudi tutti i diff di Claude" })
map("n", "<leader>ai", "<cmd>ClaudeCodeStatus<cr>", { desc = "Stato connessione Claude" })
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "oil", "snacks_picker_list" },
	callback = function(ev)
		map({ "n", "x" }, "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", { buffer = ev.buf, desc = "Aggiungi file a Claude" })
	end,
})
