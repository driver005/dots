vim9script

# ---------- UI ----------
silent! colorscheme catppuccin_mocha

# Airline (popular statusline/tabline)
g:airline_powerline_fonts = 0
g:airline#extensions#tabline#enabled = 1
g:airline#extensions#tabline#formatter = 'unique_tail'
g:airline#extensions#branch#enabled = 1
g:airline#extensions#coc#enabled = 1
g:airline_theme = 'catppuccin_mocha'

# Startify
g:startify_change_to_dir = 0
g:startify_session_persistence = 0

# Which-key (if installed)
if exists(':WhichKey') == 2
  nnoremap <silent> <leader> :WhichKey '<Space>'<CR>
  nnoremap <silent> <localleader> :WhichKey ','<CR>
endif
