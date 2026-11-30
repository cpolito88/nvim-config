# nvim-config

A distro-free Neovim 0.12 configuration built around the native `vim.pack` plugin manager and tuned for agentic coding with Claude Code.
It is inspired by [Effective Neovim setup for agentic coding towards 2027](https://www.devas.life/effective-neovim-setup-for-agentic-coding-towards-2027/) and adapted for **Python, Terraform, SQL, Markdown** and the occasional **Java**.

## Features

- **No distro, no lazy.nvim**: every plugin is declared in a single `vim.pack.add()` call. Versions are pinned in `nvim-pack-lock.json`.
- **Built-in UI**: the new `ui2` message/cmdline UI, a floating cmdline ([tiny-cmdline](https://github.com/rachartier/tiny-cmdline.nvim)) and `cmdheight=0`.
- **LSP** via native `vim.lsp.enable()` with server overrides in `after/lsp/`. Servers are installed by Mason.
- **Agent-friendly**:
  - Buffers reload automatically when an agent edits files on disk.
  - Claude Code can connect to Neovim as an IDE ([claudecode.nvim](https://github.com/coder/claudecode.nvim)).
  - Keymaps copy `path#Lline` references or code blocks to paste into a prompt.
  - Agent changes can be reviewed with lazygit, codediff and the mini.diff overlay.

| Area | Plugins |
|---|---|
| UI | onedark.nvim (Atom One Dark, transparent), mini.icons, lualine, incline, which-key, todo-comments, nvim-highlight-colors |
| Picker / notifications / lazygit | snacks.nvim |
| File explorer | oil.nvim |
| Syntax | nvim-treesitter (`main` branch) |
| LSP / tools | nvim-lspconfig, mason, mason-tool-installer |
| Completion | blink.cmp, friendly-snippets, mini.pairs |
| Formatting | conform.nvim (format on save) |
| Git | gitsigns, mini.diff ([craftzdog fork](https://github.com/craftzdog/mini.diff/tree/feat/grouping)), codediff.nvim, gitlinker |
| AI | copilot.lua, claudecode.nvim |

### Language support

| Language | LSP | Formatter |
|---|---|---|
| Python | basedpyright, ruff | ruff (organize imports + format) |
| Terraform / HCL | terraform-ls, tflint | `terraform fmt` |
| SQL | none | sql-formatter (manual only, `<leader>f`) |
| Markdown | marksman | prettierd / prettier |
| Java | jdtls | jdtls |
| Lua | lua_ls | stylua |
| YAML / JSON | yamlls, jsonls | prettierd / prettier |
| Shell / fish | bashls | shfmt / fish_indent |

## Requirements

- **Neovim >= 0.12**
- git, curl, a C compiler (`xcode-select --install` on macOS)
- A [Nerd Font](https://www.nerdfonts.com/) and a true-color terminal (Ghostty recommended)
- CLI tools:

```sh
brew install neovim ripgrep fd lazygit git-delta tree-sitter-cli node terraform tflint
```

- Python language server. It is installed with [uv](https://docs.astral.sh/uv/) instead of Mason:

```sh
uv tool install basedpyright
```

- Java 21+ for jdtls (optional). If your default JDK is older, edit `after/lsp/jdtls.lua` to point at a JDK 21.

## Installation

```sh
# back up any existing config
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak

git clone https://github.com/cpolito88/nvim-config ~/.config/nvim
nvim
```

The first start runs these steps on its own:

1. `vim.pack` clones every plugin at the revision in `nvim-pack-lock.json`.
2. nvim-treesitter downloads and compiles the parsers.
3. Mason installs the language servers and formatters. Check progress with `:Mason`.
4. blink.cmp downloads its prebuilt fuzzy matcher.

Restart once everything finishes (`ZR` or `:restart`).

### Optional setup

- **Copilot**: run `:Copilot auth` once.
- **Alt keymaps on macOS**: the Copilot `Alt` mappings need the Option key to send Alt. In Ghostty, set `macos-option-as-alt = left`. This keeps the right Option key free for symbols on non-US layouts.
- **lazygit with delta**: add this to the lazygit config. On macOS it is at `~/Library/Application Support/lazygit/config.yml`.

```yaml
git:
  pagers:
    - pager: delta --dark --paging=never
```

### Claude Code integration

Claude Code runs in a **separate terminal split**, not inside Neovim, so `:restart` never kills it.

1. Open Neovim in the project. The claudecode.nvim server starts automatically.
2. In another terminal split, in the same directory, run `claude` and type `/ide`. Then pick Neovim.
3. When the connection is up, the statusline shows **󰚩 Claude**.
4. Claude now sees your current file and selection. Its proposed edits open as diffs in Neovim; accept or reject them with `<leader>aa` / `<leader>ad`.

After `:restart` in Neovim, run `/ide` in Claude again to reconnect.

## Keymaps

The leader key is `<Space>`. Press `<Space>` and wait a moment to see the available keys in which-key.

### Editing

| Keys | Mode | Action |
|---|---|---|
| `jk` | i | Exit insert mode |
| `x` | n | Delete a character without yanking |
| `<leader>d` / `<leader>c` | n, x | Delete / change without yanking |
| `<leader>p` | x | Paste over the selection without yanking it |
| `<leader>o` / `<leader>O` | n | Open a line below / above without continuing the comment |
| `<C-a>` | n | Select all |
| `+` / `-` | n | Increment / decrement the number |
| `<C-m>` | n | Jump forward in the jumplist (`<Tab>` is used for tabs) |
| `ZR` | n | `:restart` Neovim and restore the session |

### Tabs, windows, buffers

| Keys | Action |
|---|---|
| `te` | New tab |
| `<Tab>` / `<S-Tab>` | Next / previous tab |
| `ss` / `sv` | Horizontal / vertical split |
| `sh` `sj` `sk` `sl` | Move to the left / down / up / right window |
| `<leader>bd` | Close all hidden buffers that have no unsaved changes |

### Picker (snacks) and explorer (oil)

| Keys | Action |
|---|---|
| `;f` | Find files (including hidden ones) |
| `;r` | Live grep |
| `;;` | Resume the last picker |
| `\\` | Open buffers |
| `;e` | Diagnostics |
| `;s` | Document symbols |
| `;t` | TODO comments |
| `;k` | Keymaps |
| `;n` | Notification history |
| `;h` | Git hunks |
| `;g` | Lazygit (press `e` there to open the file in Neovim) |
| `sf` | Open oil in a floating window with preview (`h` parent, `l` open, `q` close) |

### LSP

| Keys | Mode | Action |
|---|---|---|
| `gd` / `gD` | n | Go to definition / declaration |
| `gy` | n | Go to type definition |
| `gr` | n | References |
| `gI` | n | Implementations |
| `;c` | n | Incoming calls |
| `K` | n | Hover |
| `gK` / `<C-k>` | n / i | Signature help |
| `<C-j>` | n | Next diagnostic (opens a float) |
| `<leader>ca` | n, x | Code action |
| `<leader>cr` | n | Rename symbol |
| `<leader>cR` | n | Rename file and update imports |
| `<leader>f` | n, x | Format |
| `<leader>cl` | n | LSP health/info |

### Completion (blink.cmp)

| Keys | Action |
|---|---|
| `<CR>` | Accept |
| `<C-n>` / `<C-p>` or `<Up>` / `<Down>` | Next / previous item |
| `<C-space>` | Open the menu / toggle docs |
| `<C-e>` | Close |
| `<Tab>` / `<S-Tab>` | Jump between snippet placeholders |

### Copilot (insert mode)

| Keys | Action |
|---|---|
| `<C-l>` | Accept the suggestion |
| `<M-l>` / `<M-L>` | Accept a word / line |
| `<M-]>` / `<M-[>` | Next / previous suggestion |
| `<C-]>` | Dismiss |

### Git

| Keys | Mode | Action |
|---|---|---|
| `]c` / `[c` | n | Next / previous hunk |
| `<leader>gh` | n, x | Stage / unstage the hunk |
| `<leader>gr` | n | Reset the hunk |
| `<leader>gs` | n | Stage the buffer |
| `<leader>gb` / `<leader>gB` | n | Blame the line / buffer |
| `<leader>gd` | n | Toggle the mini.diff overlay (inline diff) |
| `<leader>go` | n, x | Open the file/line on GitHub |
| `<leader>dv` | n | CodeDiff: side-by-side review of local changes |
| `<leader>dh` | n, x | CodeDiff: history of the file / selected lines |
| `<leader>dH` | n | CodeDiff: repository history |

### Claude Code and agent helpers

| Keys | Mode | Action |
|---|---|---|
| `<leader>ab` | n | Add the current buffer to Claude's context |
| `<leader>as` | x | Send the selection to Claude |
| `<leader>as` | n (oil / picker) | Add the file under the cursor to Claude's context |
| `<leader>aa` / `<leader>ad` | n | Accept / reject Claude's proposed diff |
| `<leader>aD` | n | Close all Claude diffs |
| `<leader>ai` | n | Claude connection status |
| `<leader>yf` | n | Copy `relative/path#L<line>` |
| `<leader>yp` | n | Copy the absolute path |
| `<leader>cc` | x | Copy the selection as a Markdown code block with the file and line range |
| `<leader>j` | n | Open the project manifest (`pyproject.toml`, `package.json`, …) in a float |

## Commands

| Command | Action |
|---|---|
| `:ToggleFormatter` / `:ToggleFormatter!` | Toggle format-on-save for the buffer / globally |
| `:PackUpdate` | Update plugins. Review the diff and confirm with `:w` |
| `:PackClean` | Delete plugins that are no longer in the config |
| `:Mason` | Manage LSP servers and formatters |
| `:CodeDiff` | Diff and history explorer |
| `:GitLink` | Copy the GitHub URL of the current line |

## Layout

```
init.lua                  -- entry point
lua/core/utils.lua        -- helpers (project root, path copy, floating file)
lua/core/config/          -- options, keymaps, autocmds, commands (no plugins)
lua/core/plugins/init.lua -- single vim.pack.add() with every plugin
lua/core/plugins/*.lua    -- plugin setup grouped by area; keymaps.lua is loaded last
after/lsp/*.lua           -- per-server LSP overrides
nvim-pack-lock.json       -- pinned plugin revisions
```
