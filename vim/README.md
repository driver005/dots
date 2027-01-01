# Vim config (ported from LazyVim)

Scope: **C (max parity, equivalent plugins)**, split **S2 (per-topic)**.  
Source inspected: `../nvim/lazyvim.json`, `../nvim/lua/config/*`, `../nvim/lua/plugins/*`.

## Layout

```text
vim/
  vimrc                  # entrypoint (sources config/*)
  config/
    options.vim          # options + cppm filetype + secrets load
    keymaps.vim          # core keymaps
    autocmds.vim         # spell/checktime/trim/autosave/session-scratch
    plugins.vim          # vim-plug declarations
    ui.vim               # colors/airline/startify/which-key
    search.vim           # fzf/NERDTree/yankring/undotree/motion
    git.vim              # fugitive/gitgutter
    lsp.vim              # COC (LSP+completion) + ALE fallback
    tools.vim            # tasks/quickfix/markdown/AI/tests/debug
```

## Use

```sh
# run with this config
vim -u ~/dots/vim/vimrc

# or symlink as main vimrc
ln -sfnv ~/dots/vim/vimrc ~/.vimrc
```

First launch bootstraps `vim-plug` (if `curl` exists), then run:

```vim
:PlugInstall
```

COC installs extensions via `g:coc_global_extensions` on first run (needs Node.js).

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

## Plugin choices (VimAwesome popularity / requested)

| Feature | Plugin | Why |
|---|---|---|
| Fuzzy find/grep | `fzf` + `fzf.vim` + `vim-rooter` | Top modern fuzzy workflow |
| Explorer | `NERDTree` (+ git plugin) | Most popular (27,440 pm) |
| Git | `vim-fugitive`, `gv.vim`, `vim-gitgutter`, `vim-rhubarb` | Top Git stack |
| LSP/completion | `coc.nvim` | Max ecosystem (requested) |
| Lint/fix fallback | `ALE` | Popular fallback |
| Statusline/tabline | `vim-airline` + themes | More popular than lightline |
| Comments | `nerdcommenter` | More popular than commentary |
| Surround/sleuth/repeat/unimpaired/abolish | tpope plugins | Staples |
| Yank history | `YankRing` | More popular by pm |
| Undo tree | `undotree` | Popular undo UI |
| Start screen | `vim-startify` | Popular |
| Motion | `vim-easymotion` | Popular |
| Auto pairs | `delimitMate` | More popular than auto-pairs |
| Multi-cursor | `vim-visual-multi` | Popular |
| Tags | `tagbar` + `vim-gutentags` | Popular outline/tags |
| Search/replace | `ctrlsf.vim` | Popular |
| Align | `vim-easy-align` | Powerful/popular |
| Snippets | `UltiSnips` + `vim-snippets` | Top snippet stack |
| Markdown preview | `instant-markdown` | More popular by pm |
| DB | `vim-dadbod` + `vim-dadbod-ui` | DB workflow |
| AI | `copilot.vim` + `vim-tabby` | AI completion |
| Test/debug | `vim-test` + `vdebug` | Popular |

## Dropped / partial (Neovim-only)

- LazyVim/Lua plugin stack, treesitter, blink/telescope Lua ecosystem, noice/edgy/dropbar.
- Custom Neovim Lua modules (`tabby_blink`, overseer components, codecompanion/mcphub).

## Key maps (high value)

- `<leader>ff` files, `<leader>sg` ripgrep, `<leader>fb` buffers, `<leader>fr` history
- `<leader>e` NERDTree toggle, `-` NERDTree find
- `gd gr gi gy K <leader>rn <leader>ca [d ]d` COC LSP
- `<leader>gg` fugitive, `]h/[h` hunks
- `<leader>oo` quickfix, `<leader>or` AsyncRun
- `<leader>u` undotree, `<leader>p` YankRing
- `<leader>tt/tT/ts/tl` tests, `<leader>dd` vdebug
- `<leader>mp` markdown preview
- `Ctrl-l` accept Copilot suggestion (insert), `<leader>cT` Tabby
