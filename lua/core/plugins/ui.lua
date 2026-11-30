-- Colorscheme
-- Colorscheme: Atom One Dark. Sfondo trasparente per usare quello di Ghostty (One Double Dark + opacità)
require("onedark").setup({
	style = "dark",
	transparent = true,
	lualine = { transparent = true },
	diagnostics = { darker = true, background = true },
})
require("onedark").load()

-- Icone (fa anche da sostituto di nvim-web-devicons)
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- Snacks: picker, notifiche, indent, statuscolumn, lazygit, ...
require("snacks").setup({
	bigfile = { enabled = true },
	quickfile = { enabled = true },
	notifier = { enabled = true },
	indent = { enabled = true },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	input = { enabled = true },
	picker = {
		enabled = true,
		sources = {
			files = { hidden = true },
			grep = { hidden = true },
			explorer = { hidden = true },
		},
	},
	lazygit = { enabled = true },
	scroll = { enabled = false },
})

-- Statusline globale
local function root_name()
	return "󱉭 " .. vim.fs.basename(require("core.utils").root())
end
require("lualine").setup({
	options = {
		theme = "auto",
		globalstatus = true,
		component_separators = "",
		section_separators = { left = "", right = "" },
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { root_name, "branch" },
		lualine_c = {
			{ "diagnostics" },
			{ "filename", path = 1, symbols = { modified = " ●", readonly = " " } },
		},
		lualine_x = {
			{
				function()
					return "recording @" .. vim.fn.reg_recording()
				end,
				cond = function()
					return vim.fn.reg_recording() ~= ""
				end,
			},
			{
				function()
					return " "
				end,
				cond = function()
					return package.loaded["copilot"] ~= nil
						and not require("copilot.client").is_disabled()
				end,
			},
			{
				function()
					return "󰚩 Claude"
				end,
				cond = function()
					local ok, cc = pcall(require, "claudecode")
					return ok and cc.is_claude_connected()
				end,
				color = "DiagnosticOk",
			},
			"diff",
			"filetype",
		},
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
	extensions = { "oil", "quickfix", "man" },
})

-- Etichetta col nome file in alto a destra di ogni finestra
require("incline").setup({
	window = { padding = 0, margin = { horizontal = 0 } },
	hide = { cursorline = true },
	render = function(props)
		local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
		if name == "" then
			name = "[No Name]"
		end
		local icon, hl = MiniIcons.get("file", name)
		return {
			{ " " .. icon .. " ", group = hl },
			{ name .. " ", gui = vim.bo[props.buf].modified and "bold,italic" or "bold" },
		}
	end,
})

-- Cmdline flottante (ui2) con allineamento del menu di blink.cmp
require("tiny-cmdline").setup({
	position = { y = "15%" },
	on_reposition = require("tiny-cmdline").adapters.blink,
})

require("which-key").setup({ preset = "helix", delay = 400 })
require("which-key").add({
	{ "<leader>a", group = "Claude Code" },
	{ "<leader>b", group = "buffer" },
	{ "<leader>c", group = "code" },
	{ "<leader>d", group = "diff" },
	{ "<leader>g", group = "git" },
	{ "<leader>y", group = "copia riferimenti" },
	{ ";", group = "picker" },
	{ "s", group = "split/finestre" },
})

require("todo-comments").setup()
require("nvim-highlight-colors").setup({ enable_tailwind = false })
