-- Usa automaticamente il .venv del progetto (uv/poetry/venv) se presente
return {
	before_init = function(_, config)
		local root = config.root_dir
		if not root then
			return
		end
		for _, venv in ipairs({ ".venv", "venv" }) do
			local python = root .. "/" .. venv .. "/bin/python"
			if vim.uv.fs_stat(python) then
				config.settings.python = vim.tbl_extend("force", config.settings.python or {}, { pythonPath = python })
				return
			end
		end
	end,
	settings = {
		basedpyright = {
			disableOrganizeImports = true, -- lo fa ruff
			analysis = {
				typeCheckingMode = "standard",
				autoImportCompletions = true,
				diagnosticMode = "openFilesOnly",
				inlayHints = { callArgumentNames = "partial", functionReturnTypes = true, variableTypes = false },
			},
		},
	},
}
