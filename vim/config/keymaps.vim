vim9script

# ---------- Keymaps (from lua/config/keymaps.lua) ----------
# <C-g> = universal escape/quit
nnoremap <silent> <C-g> <Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>
inoremap <silent> <C-g> <Esc>
vnoremap <silent> <C-g> <Esc>
onoremap <silent> <C-g> <Esc>
cnoremap <C-g> <C-c>

# Open current file with system app (xdg-open/start/open)
def OpenWithSystemApp()
  var path = expand('%:p')
  if empty(path)
    echohl WarningMsg | echom 'Buffer has no file' | echohl None
    return
  endif
  var cmd: list<string>
  if executable('xdg-open')
    cmd = ['xdg-open', path]
  elseif executable('open')
    cmd = ['open', path]
  elseif executable('wslview')
    cmd = ['wslview', path]
  elseif has('win32')
    cmd = ['cmd.exe', '/c', 'start', '', path]
  else
    echohl WarningMsg | echom 'No system opener found' | echohl None
    return
  endif
  job_start(cmd, {err_cb: (_, __) => {}})
enddef
nnoremap <silent> <leader>fo <ScriptCmd>OpenWithSystemApp()<CR>

# Quality-of-life
nnoremap <silent> <leader>w :write<CR>
nnoremap <silent> <leader>q :quit<CR>
nnoremap <silent> <leader>bd :bdelete<CR>
nnoremap <silent> <leader>bn :bnext<CR>
nnoremap <silent> <leader>bp :bprevious<CR>

# Window nav
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

# Better indent keep selection
vnoremap < <gv
vnoremap > >gv

# Move lines (mini.move equivalent)
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
inoremap <A-j> <Esc>:m .+1<CR>==gi
inoremap <A-k> <Esc>:m .-2<CR>==gi
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv
