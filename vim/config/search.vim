vim9script

# ---------- Search / nav / editing ----------
# FZF / rooter
g:rooter_patterns = ['.git', 'Makefile', 'package.json', 'Cargo.toml', 'go.mod', 'BUILD', 'WORKSPACE']
nnoremap <silent> <leader><space> :Files<CR>
nnoremap <silent> <leader>ff :Files<CR>
nnoremap <silent> <leader>fr :History<CR>
nnoremap <silent> <leader>fb :Buffers<CR>
nnoremap <silent> <leader>sg :Rg<CR>
nnoremap <silent> <leader>sb :BLines<CR>
nnoremap <silent> <leader>sh :Helptags<CR>
nnoremap <silent> <leader>sc :Commands<CR>

# NERDTree (popular explorer)
g:NERDTreeShowHidden = 1
g:NERDTreeMinimalUI = 1
g:NERDTreeQuitOnOpen = 0
nnoremap <silent> <leader>e :NERDTreeToggle<CR>
nnoremap <silent> <leader>fe :NERDTreeFind<CR>
nnoremap <silent> - :NERDTreeFind<CR>

# YankRing (more popular)
g:yankring_history_dir = expand('~/.vim')
nnoremap <silent> <leader>p :YRShow<CR>

# Undo tree
nnoremap <silent> <leader>u :UndotreeToggle<CR>

# EasyAlign
xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)

# Ctrlsf
nmap <leader>sr <Plug>CtrlSFPrompt
vmap <leader>sr <Plug>CtrlSFVwordPath
nnoremap <silent> <leader>sR :CtrlSFToggle<CR>

# EasyMotion
map <leader>j <Plug>(easymotion-s)
map <leader>/ <Plug>(easymotion-sn)
