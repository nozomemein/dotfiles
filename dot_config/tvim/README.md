# tvim

Personal Neovim configuration, and the only one. It lives under its own app
name instead of `~/.config/nvim`: `~/.config/.zsh/common.zsh` exports
`NVIM_APPNAME=tvim`, so `nvim`, `tv`, `tvim` and `$EDITOR` all load it.

A Neovim started without that variable (launched from a GUI app, for example)
looks at `~/.config/nvim`, which this repo no longer manages.

## Layout

```
init.lua                 leader key, then require("core")
lua/core/
  init.lua               load order: options -> lazy -> autocmds -> mappings
  options.lua            vim.o / vim.opt
  autocmds.lua
  lazy.lua               lazy.nvim bootstrap and options
  theme.lua              colorscheme single source of truth (M.current)
  mappings.lua           ALL keymaps; M.lsp(bufnr) for the buffer-local LSP ones
lua/plugins/*.lua        lazy.nvim specs only (what to install, when to load)
lua/configs/*.lua        option tables / setup functions for the bigger plugins,
                         referenced from the specs
themes/<name>/           local colorschemes loaded as lazy.nvim `dir` plugins
                         (colors/, lua/<name>/, lua/lualine/themes/)
```

Rules of thumb:

- A keymap goes in `core/mappings.lua`, never in a plugin spec.
- A plugin whose options fit in a few lines stays inline in `plugins/`.
  Anything with helper functions or more than a screenful goes to `configs/`.
- Switching colorscheme: change `M.current` in `core/theme.lua`, then `:Lazy sync`.

## Checks

```
VIMRUNTIME=$(nvim --clean --headless +'lua io.stdout:write(vim.env.VIMRUNTIME)' +qa 2>&1) \
  ~/.local/share/tvim/mason/bin/lua-language-server --check ~/.config/tvim --checklevel=Warning
```
