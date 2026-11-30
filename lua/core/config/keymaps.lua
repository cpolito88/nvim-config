-- Keymap che non dipendono da plugin (quelle dei plugin: core/plugins/keymaps.lua)
local map = vim.keymap.set
local utils = require("core.utils")

map("i", "jk", "<Esc>", { desc = "Esci da insert" })

-- Editing senza sporcare il registro di yank
map("n", "x", '"_x')
map({ "n", "x" }, "<leader>d", '"_d', { desc = "Delete senza yank" })
map({ "n", "x" }, "<leader>c", '"_c', { desc = "Change senza yank" })
map("x", "<leader>p", '"_dP', { desc = "Paste senza yank" })
map("n", "<leader>o", "o<Esc>^Da", { desc = "Nuova riga sotto (senza commento)" })
map("n", "<leader>O", "O<Esc>^Da", { desc = "Nuova riga sopra (senza commento)" })
map("n", "<C-a>", "gg<S-v>G", { desc = "Seleziona tutto" })
map("n", "+", "<C-a>", { desc = "Incrementa" })
map("n", "-", "<C-x>", { desc = "Decrementa" })

-- Tab
map("n", "te", "<cmd>tabedit<cr>", { desc = "Nuovo tab" })
map("n", "<Tab>", "<cmd>tabnext<cr>", { desc = "Tab successivo" })
map("n", "<S-Tab>", "<cmd>tabprev<cr>", { desc = "Tab precedente" })
-- <Tab> == <C-i>: il salto in avanti nella jumplist passa su <C-m> (Ghostty lo distingue da <CR>)
map("n", "<C-m>", "<C-i>", { desc = "Jumplist avanti" })

-- Finestre
map("n", "ss", "<cmd>split<cr>", { desc = "Split orizzontale" })
map("n", "sv", "<cmd>vsplit<cr>", { desc = "Split verticale" })
map("n", "sh", "<C-w>h", { desc = "Finestra a sinistra" })
map("n", "sj", "<C-w>j", { desc = "Finestra sotto" })
map("n", "sk", "<C-w>k", { desc = "Finestra sopra" })
map("n", "sl", "<C-w>l", { desc = "Finestra a destra" })

-- Buffer: chiude tutti i buffer nascosti (tranne quelli non salvati)
map("n", "<leader>bd", function()
	local visible = {}
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		visible[vim.api.nvim_win_get_buf(win)] = true
	end
	local n = 0
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.bo[buf].buflisted and not visible[buf] and not vim.bo[buf].modified then
			vim.api.nvim_buf_delete(buf, {})
			n = n + 1
		end
	end
	vim.notify(n .. " buffer chiusi")
end, { desc = "Chiudi buffer nascosti" })

-- Diagnostica
map("n", "<C-j>", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Prossima diagnostica" })

-- Riavvio con ripristino sessione
map("n", "ZR", "<cmd>restart<cr>", { desc = "Riavvia Neovim" })

-- Helper per agent (incolla riferimenti nel prompt di Claude Code)
map("n", "<leader>yf", function()
	utils.copy(utils.relpath() .. "#L" .. vim.fn.line("."), "riferimento")
end, { desc = "Copia path#Lriga" })
map("n", "<leader>yp", function()
	utils.copy(vim.api.nvim_buf_get_name(0), "path assoluto")
end, { desc = "Copia path assoluto" })
map("x", "<leader>cc", function()
	local s, e = vim.fn.line("v"), vim.fn.line(".")
	if s > e then
		s, e = e, s
	end
	local lines = vim.api.nvim_buf_get_lines(0, s - 1, e, false)
	local text = ("```%s file=%s lines=%d-%d\n%s\n```"):format(
		vim.bo.filetype,
		utils.relpath(),
		s,
		e,
		table.concat(lines, "\n")
	)
	vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
	utils.copy(text, "blocco")
end, { desc = "Copia selezione come code block" })
map("n", "<leader>j", function()
	local root = utils.root()
	for _, f in ipairs({ "pyproject.toml", "package.json", "pom.xml", "build.gradle" }) do
		if vim.uv.fs_stat(root .. "/" .. f) then
			return utils.float_file(root .. "/" .. f)
		end
	end
	vim.notify("Nessun manifest di progetto trovato", vim.log.levels.WARN)
end, { desc = "Apri manifest progetto (float)" })
