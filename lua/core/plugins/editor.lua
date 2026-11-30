require("oil").setup({
	default_file_explorer = true,
	view_options = { show_hidden = true },
	float = {
		max_width = 0.8,
		max_height = 0.8,
		preview_split = "right",
	},
	keymaps = {
		["h"] = { "actions.parent", mode = "n" },
		["l"] = { "actions.select", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
	},
})

-- Aggiorna gli import via LSP quando rinomini/sposti file in oil
vim.api.nvim_create_autocmd("User", {
	pattern = "OilActionsPost",
	callback = function(ev)
		if ev.data.actions and ev.data.actions[1] and ev.data.actions[1].type == "move" then
			Snacks.rename.on_rename_file(ev.data.actions[1].src_url, ev.data.actions[1].dest_url)
		end
	end,
})

require("mini.pairs").setup()
