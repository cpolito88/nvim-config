-- nvim-treesitter (branch main): installa i parser, l'attivazione è nativa
local parsers = {
	-- Neovim / shell
	"lua", "luadoc", "vim", "vimdoc", "query", "bash", "fish", "regex",
	-- Linguaggi principali
	"python", "terraform", "hcl", "sql", "markdown", "markdown_inline", "java",
	-- Config / dati
	"json", "yaml", "toml", "xml", "csv", "ini", "dockerfile", "make",
	-- Git
	"gitcommit", "gitignore", "git_rebase", "git_config", "diff",
	-- Web (per markdown/snippet occasionali)
	"html", "css", "javascript", "typescript",
}
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("core_treesitter", { clear = true }),
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(ev.match)
		if lang and pcall(vim.treesitter.start, ev.buf, lang) then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
