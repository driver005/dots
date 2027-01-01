vim9script

# ---------- COC (max ecosystem: LSP + completion) ----------
g:coc_global_extensions = [
  'coc-json',
  'coc-yaml',
  'coc-tsserver',
  'coc-rust-analyzer',
  'coc-go',
  'coc-pyright',
  'coc-clangd',
  'coc-sh',
  'coc-markdownlint',
  'coc-snippets',
  'coc-docker',
  'coc-toml',
  'coc-sql'
]

# Use K for hover
def ShowDocumentation()
  if index(['vim', 'help'], &filetype) >= 0
    execute 'h ' .. expand('<cword>')
  elseif exists('*CocActionAsync')
    call CocActionAsync('doHover')
  else
    execute '!' .. &keywordprg .. ' ' .. expand('<cword>')
  endif
enddef

# GoTo / actions
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> <leader>rn <Plug>(coc-rename)
nmap <silent> <leader>ca <Plug>(coc-codeaction-cursor)
xmap <silent> <leader>ca <Plug>(coc-codeaction-selected)
nmap <silent> <leader>cd <Cmd>CocDiagnostics<CR>
nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)
nmap <silent> <leader>cf <Plug>(coc-format)
nnoremap <silent> K <ScriptCmd>ShowDocumentation()<CR>

# Completion (Tab/S-Tab/CR)
inoremap <silent><expr> <TAB> coc#pum#visible() ? coc#pum#next(1) : CheckBackspace() ? "\<Tab>" : coc#refresh()
inoremap <expr> <S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

def CheckBackspace(): bool
  var col = col('.') - 1
  return col <= 0 || getline('.')[col - 1] =~# '\s'
enddef

inoremap <silent><expr> <C-Space> coc#refresh()

# ALE fallback (linters/formatters outside COC when needed)
g:ale_fix_on_save = 0
g:ale_linters_explicit = 0
g:ale_sign_error = 'E'
g:ale_sign_warning = 'W'
nnoremap <silent> <leader>cF :ALEFix<CR>
