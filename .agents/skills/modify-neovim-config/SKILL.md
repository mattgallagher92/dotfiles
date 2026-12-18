---
name: modify-neovim-config
description: Modify, extend, or troubleshoot this dotfiles repository's Neovim configuration (plugins, keymaps, filetype settings, LSPs, formatting, and Tree-sitter). Use whenever adding plugins, changing Neovim options, editing Lua config files, or answering questions about how this Neovim setup is structured.
---

# Modify Neovim Configuration

## Where files live

Neovim configuration is managed as a GNU Stow package at `nvim/.config/nvim/` (not directly in `~/.config/nvim/`).

```text
nvim/.config/nvim/
├── init.lua                 # Core options, global keymaps, requires config.* modules
├── after/
│   ├── ftplugin/<ft>.lua    # Buffer-local filetype overrides (vim.opt_local.*)
│   └── lsp/<server>.lua     # Native LSP configs for servers managed outside Mason
├── lua/config/
│   ├── lazy.lua             # Bootstraps lazy.nvim and imports config.plugins
│   ├── plugins/<topic>.lua  # Auto-imported lazy.nvim plugin specs
│   └── <module>.lua         # Core non-plugin modules (explicitly required in init.lua)
├── plugin/                  # Auto-sourced Neovim plugins (e.g. floaterminal.lua)
├── parser/                  # Manually built Tree-sitter .so parsers (gitignored)
└── queries/                 # Tree-sitter queries for manual parsers
```

## Conventions

### Plugins (`lazy.nvim`)
- Add new plugins in a topic file under `nvim/.config/nvim/lua/config/plugins/<topic>.lua`. `lazy.lua` uses `{ import = "config.plugins" }`, so new files are loaded automatically without editing `init.lua`.
- Prefer lazy loading via `cmd`, `keys`, `ft`, or `event`.
- For plugins whose `build` step calls a Vimscript function (e.g. `mkdp#util#install`), force-load the plugin inside `build` first so lazy loading does not cause `E117: Unknown function`:
  ```lua
  build = function()
    require("lazy").load({ plugins = { "<plugin-name>" } })
    vim.fn["<vimscript_fn>"]()
  end,
  ```
  If the plugin defines buffer-local commands on `FileType` and is lazy-loaded via `cmd`/`keys`, run `vim.cmd([[do FileType]])` in `config` so commands register for the already-open buffer.

### Keymaps & `which-key.nvim`
- Leader is `<Space>`, localleader is `\`.
- Before choosing a keymap, grep for `leader>` across `nvim/.config/nvim/` to avoid collisions (for example, `<leader>c*` is used by quickfix in `lua/config/quickfix.lua`).
- When introducing a new `<leader><prefix>` group, add it in alphabetical order to the `spec` table in `nvim/.config/nvim/lua/config/plugins/completion.lua`.
- Write keymap descriptions using bracketed mnemonics, e.g. `"[M]arkdown [p]review toggle"`, `"[G]it [S]tatus"`.

### Deliberate stack choices
- **Tree-sitter is manual (no `nvim-treesitter` plugin):** Parsers are built manually into `parser/<lang>.so` (gitignored), queries live in `queries/<lang>/`, and highlighting is enabled with `vim.treesitter.start()` via `FileType` autocmds in `lua/config/treesitter.lua`. Do **not** add `nvim-treesitter/nvim-treesitter` as a plugin dependency without asking the user first.
- **LSP & tools:** Managed via `mason-tool-installer.nvim` + `mason-lspconfig.nvim` + `nvim-lspconfig` in `lua/config/plugins/lsp.lua`. Servers requiring fine-grained control outside Mason (like `fsautocomplete`) use `after/lsp/<server>.lua` plus `vim.lsp.enable(...)` in `lua/config/lsp.lua`.
- **Completion:** Uses `blink.cmp` (v2, with its native matcher `build` step) in `lua/config/plugins/completion.lua`, not `nvim-cmp`.
- **Formatting:** Uses `conform.nvim` (`lua/config/plugins/formatting.lua`) with `stylua` for Lua.
- **Notes / Obsidian:** `lua/config/plugins/notes.lua` scopes `obsidian.nvim` strictly to `~/obsidian/**/*.md` with `ui.enable = false`. Keep general Markdown config separate from Obsidian-specific config.

### Lua style
- Follow `nvim/.config/nvim/.editorconfig` and `stylua` conventions: 2-space indentation, double quotes, trailing commas in multiline tables.

## After making changes
- In environments where `nvim` or `stylua` is unavailable (e.g. sandboxed containers), remind the user of host-side steps:
  1. Run `stow nvim` from the dotfiles root if individual files rather than `~/.config/nvim` are stowed.
  2. Run `:Lazy sync` (or `:Lazy build <plugin>`) in Neovim to install/build new plugins.
