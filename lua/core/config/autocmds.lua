local group = vim.api.nvim_create_augroup("core", { clear = true })
local au = function(event, opts)
	opts.group = group
	vim.api.nvim_create_autocmd(event, opts)
end

-- Ricarica i file modificati da fuori (es. da Claude Code in un altro split)
au({ "FocusGained", "BufEnter", "CursorHold", "TermLeave" }, {
	callback = function()
		if vim.o.buftype ~= "nofile" and vim.fn.getcmdwintype() == "" then
			vim.cmd("checktime")
		end
	end,
})

au("TextYankPost", {
	callback = function()
		vim.hl.on_yank({ timeout = 150 })
	end,
})

-- Torna all'ultima posizione del cursore
au("BufReadPost", {
	callback = function(ev)
		local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
		if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Chiudi con q le finestre "di servizio"
au("FileType", {
	pattern = { "help", "qf", "checkhealth", "man", "nvim-pack", "lspinfo", "notify" },
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
	end,
})

-- Wrap e spell per il testo
au("FileType", {
	pattern = { "markdown", "gitcommit", "text" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
	end,
})

-- Ridimensiona gli split quando cambia la finestra del terminale
au("VimResized", { command = "tabdo wincmd =" })
