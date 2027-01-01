vim9script

# ---------- Basics / options (from lua/config/options.lua) ----------
set encoding=utf-8
set nocompatible
filetype plugin indent on
syntax on

set number
set relativenumber
set signcolumn=yes
set cursorline
set wrap
set linebreak
set breakindent
set termguicolors
set background=dark
set mouse=a
set clipboard=unnamedplus
set updatetime=200
set timeoutlen=400
set ignorecase
set smartcase
set incsearch
set hlsearch
set splitbelow
set splitright
set scrolloff=4
set sidescrolloff=8
set laststatus=2
set showmode
set wildmenu
set wildmode=longest:full,full
set completeopt=menuone,noselect,popup
set hidden
set autoread
set undofile
set swapfile
set nobackup
set writebackup
set confirm
set expandtab
set shiftwidth=2
set tabstop=2
set softtabstop=2
set smartindent
set shiftround
set foldmethod=indent
set foldlevel=99
set list
set listchars=tab:»\ ,trail:·,nbsp:␣

# Bigger recentf/savehist (LazyVim shada/history)
set history=1000
set viminfo=!,'1000,<100,s10,h

# Bazel errorformat fix: keep real ERROR:file:line:col matches, drop bogus continuation lines.
&errorformat = "%EERROR: %f:%l:%c: %m," .. &errorformat .. ",%-G%.%#"

# Disable legacy providers/plugins we don't need
g:loaded_perl_provider = 0
g:loaded_ruby_provider = 0
g:loaded_node_provider = 0
g:loaded_python3_provider = 0

# ---------- filetype tweaks ----------
augroup filetype_cppm
  autocmd!
  autocmd BufRead,BufNewFile *.cppm setfiletype cpp
augroup END

# ---------- Load secrets from ~/.bashrc.secrets (env only if unset/empty) ----------
def LoadSecrets()
  var secrets = expand('~/.bashrc.secrets')
  if !filereadable(secrets)
    return
  endif
  for line in readfile(secrets)
    var m = matchlist(line, '^\s*export\s\+\([A-Za-z_][A-Za-z0-9_]*\)=\(.*\)$')
    if empty(m)
      continue
    endif
    var key = m[1]
    var val = m[2]
    val = substitute(val, '^"\(.*\)"$', '\1', '')
    val = substitute(val, "^'\\(.*\\)'$", '\1', '')
    if empty(getenv(key))
      setenv(key, val)
    endif
  endfor
enddef
LoadSecrets()
