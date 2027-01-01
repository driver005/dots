# Vim config (ported from LazyVim)

Scope: **C (max parity, equivalent plugins)**.  
Source inspected: `../nvim/lazyvim.json`, `../nvim/lua/config/*`, `../nvim/lua/plugins/*`.

## Use

```sh
# run with this config
vim -u ~/dots/vim/vimrc

# or symlink as main vimrc
ln -sfn ~/dots/vim/vimrc ~/.vimrc
```

First launch bootstraps `vim-plug` (if `curl` exists), then run:

```vim
:PlugInstall
```

## Behavior ported (from LazyVim config)

- `<C-g>` universal escape/quit (normal/insert/visual/operator/cmdline)
- `<leader>fo` open current file with system app (`xdg-open`/`open`/`wslview`)
- `*.cppm` -> `cpp` filetype
- Bazel `errorformat` fix (`ERROR:file:line:col:` + drop bogus continuation lines)
- big history/viminfo (`history=1000`, viminfo like LazyVim shada)
- load secrets from `~/.bashrc.secrets` into env (only when unset/empty)
- spell enabled for normal file buffers; markdown foldmethod=`indent`
- continuous `checktime` on CursorHold/FocusGained/BufEnter
- trim trailing whitespace on save (skips markdown/diff/gitsendemail/mail and autosave writes)
- auto-save visited file buffers (5s debounce + on leave/focus lost)
- restore last session per cwd, else open `*scratch*` buffer

## Equivalent plugin map

| LazyVim / Neovim | Vim equivalent |
|---|---|
| lazy.nvim / LazyVim | `vim-plug` |
| telescope.nvim | `fzf` + `fzf.vim` + `vim-rooter` |
| oil.nvim | `vim-dirvish` (+ `vim-eunuch`) |
| neogit / diffview | `vim-fugitive` + `gv.vim` |
| gitsigns | `vim-gitgutter` |
| nvim-lspconfig + lang extras | `yegappan/lsp` (Vim9 LSP, uses system LSP servers) |
| blink.cmp | `asyncomplete.vim` + LSP completion |
| trouble/diagnostics UI | quickfix/loclist + `vim-qf` |
| treesitter/context | Vim syntax + `context.vim` |
| aerial outline | `tagbar` (`vista` optional alternative) |
| overseer tasks | `asyncrun.vim` (+ `vim-dispatch` style workflow) |
| lualine/bufferline | `lightline.vim` + `vim-buftabline` |
| noice/edgy/dropbar/dressing | dropped (no Vim-native equivalent) |
| mini.surround | `vim-surround` |
| mini.comment | `vim-commentary` |
| mini.move | `vim-move` + Alt-j/k maps |
| yanky | `vim-yankstack` |
| inc-rename | LSP rename (`<leader>rn`) |
| dial | `vim-speeddating`/manual maps (partial) |
| persistence session | built-in `mksession` + autocmd (cwd session) |
| guess-indent | `vim-sleuth` |
| which-key | `vim-which-key` |
| markdown-preview | `markdown-preview.nvim` |
| catppuccin | `catppuccin/vim` |
| refactor/search-replace | `ctrlsf.vim` (+ quickfix) |
| rest.nvim | `vim-rest-console` |
| img-clip/emoji/cursorword | approx: emoji/cursorword plugins (img-clip partial) |
| codecompanion/mcphub/minuet/tabby blink | `copilot.vim` + `vim-tabby` (choose available) |
| nvim-dap + test.core | `vimspector` + `vim-test` (best-effort) |

## Dropped / partial (Neovim-only)

- LazyVim UI/UX framework, lazy.nvim Lua plugin specs, `vim.ui`/Lua APIs as-is.
- Treesitter, blink.cmp, telescope.nvim Lua ecosystem, noice, edgy, dropbar, dressing.
- DAP/lang extras bundle parity (only core LSP/debug/test equivalents wired).
- Custom Neovim Lua modules (`lua/config/tabby_blink.lua`, overseer Lua components, codecompanion/mcphub) replaced by Vim plugins.

## Key maps (high value)

- `<leader>ff` files, `<leader>sg` ripgrep, `<leader>fb` buffers, `<leader>fr` history
- `<leader>e` / `-` dir editor (Dirvish)
- `gd gr gi gy K <leader>rn <leader>ca [d ]d` LSP
- `<leader>gg` fugitive, `]h/[h` hunks
- `<leader>oo` quickfix, `<leader>or` AsyncRun
- `<leader>tt/tT/ts/tl` tests, vimspector HUMAN mappings
- `<leader>mp` markdown preview
- `Ctrl-l` accept Copilot suggestion (insert), `<leader>cT` Tabby
