local M = {}

M.root_markers = {
	".git",
	"pyproject.toml",
	"uv.lock",
	"setup.py",
	".terraform",
	"main.tf",
	"pom.xml",
	"build.gradle",
	"package.json",
	"Makefile",
	"lua",
}

--- Root del progetto del buffer corrente (fallback: cwd)
function M.root(buf)
	local path = vim.api.nvim_buf_get_name(buf or 0)
	path = path ~= "" and vim.fs.dirname(path) or vim.uv.cwd()
	return vim.fs.root(path, M.root_markers) or vim.uv.cwd()
end

--- Path relativo alla cwd (come lo vede un agent lanciato dalla root del repo)
function M.relpath(buf)
	local abs = vim.api.nvim_buf_get_name(buf or 0)
	return vim.fs.relpath(vim.uv.cwd(), abs) or abs
end

function M.copy(text, what)
	vim.fn.setreg("+", text)
	vim.notify(("Copiato %s: %s"):format(what, text:match("^[^\n]*")), vim.log.levels.INFO)
end

--- Apre un file in una finestra flottante centrata
function M.float_file(path)
	local w = math.floor(vim.o.columns * 0.7)
	local h = math.floor(vim.o.lines * 0.7)
	local buf = vim.fn.bufadd(path)
	vim.fn.bufload(buf)
	vim.bo[buf].buflisted = true
	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = w,
		height = h,
		col = math.floor((vim.o.columns - w) / 2),
		row = math.floor((vim.o.lines - h) / 2),
		title = " " .. vim.fn.fnamemodify(path, ":~:.") .. " ",
		title_pos = "center",
	})
	vim.keymap.set("n", "q", function()
		vim.api.nvim_win_close(win, false)
	end, { buffer = buf, nowait = true })
end

return M
