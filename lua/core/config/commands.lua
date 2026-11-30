-- Attiva/disattiva format-on-save per il buffer corrente (:ToggleFormatter!) o globalmente (:ToggleFormatter)
vim.api.nvim_create_user_command("ToggleFormatter", function(args)
	if args.bang then
		vim.g.disable_autoformat = not vim.g.disable_autoformat
		vim.notify("Format on save globale: " .. (vim.g.disable_autoformat and "OFF" or "ON"))
	else
		vim.b.disable_autoformat = not vim.b.disable_autoformat
		vim.notify("Format on save buffer: " .. (vim.b.disable_autoformat and "OFF" or "ON"))
	end
end, { bang = true, desc = "Toggle format on save" })

-- Aggiorna i plugin (vim.pack mostra un diff da confermare con :w)
vim.api.nvim_create_user_command("PackUpdate", function()
	vim.pack.update()
end, { desc = "Aggiorna plugin" })

-- Rimuove dal disco i plugin non più presenti in config
vim.api.nvim_create_user_command("PackClean", function()
	local stale = vim.iter(vim.pack.get())
		:filter(function(p)
			return not p.active
		end)
		:map(function(p)
			return p.spec.name
		end)
		:totable()
	if #stale == 0 then
		return vim.notify("Nessun plugin da rimuovere")
	end
	vim.pack.del(stale)
end, { desc = "Rimuovi plugin inutilizzati" })
