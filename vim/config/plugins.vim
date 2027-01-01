vim9script

# ---------- Plugin manager (vim-plug) ----------
var plug_path = expand('~/.vim/autoload/plug.vim')
var plug_installed = filereadable(plug_path)
if !plug_installed && executable('curl')
  silent execute '!curl -fLo ' .. shellescape(plug_path) .. ' --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  plug_installed = filereadable(plug_path)
endif

if plug_installed
  plug#begin(expand('~/.vim/plugged'))

  # Core/search/nav
  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  Plug 'junegunn/fzf.vim'
  Plug 'airblade/vim-rooter'
  Plug 'preservim/nerdtree'
  Plug 'Xuyuanp/nerdtree-git-plugin'
  Plug 'tpope/vim-eunuch'
  Plug 'tpope/vim-unimpaired'
  Plug 'tpope/vim-repeat'
  Plug 'tpope/vim-sleuth'
  Plug 'tpope/vim-surround'
  Plug 'preservim/nerdcommenter'
  Plug 'tpope/vim-abolish'
  Plug 'tpope/vim-obsession'

  # Git
  Plug 'tpope/vim-fugitive'
  Plug 'tpope/vim-rhubarb'
  Plug 'junegunn/gv.vim'
  Plug 'airblade/vim-gitgutter'

  # LSP / completion / lint / tasks (COC max ecosystem)
  Plug 'neoclide/coc.nvim', { 'branch': 'release' }
  Plug 'dense-analysis/ale'
  Plug 'skywind3000/asyncrun.vim'
  Plug 'tpope/vim-dispatch'
  Plug 'romainl/vim-qf'

  # UI
  Plug 'catppuccin/vim', { 'as': 'catppuccin' }
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  Plug 'liuchengxu/vim-which-key'
  Plug 'wellle/context.vim'
  Plug 'preservim/tagbar'
  Plug 'Yggdroot/indentLine'
  Plug 'itchyny/vim-cursorword'
  Plug 'mhinz/vim-startify'

  # Editing/search
  Plug 'vim-scripts/YankRing.vim'
  Plug 'dyng/ctrlsf.vim'
  Plug 'junegunn/vim-easy-align'
  Plug 'mbbill/undotree'
  Plug 'easymotion/vim-easymotion'
  Plug 'Raimondi/delimitMate'
  Plug 'mg979/vim-visual-multi'
  Plug 'ludovicchabant/vim-gutentags'

  # Snippets
  Plug 'SirVer/ultisnips'
  Plug 'honza/vim-snippets'

  # Markdown / rest / db / misc
  Plug 'instant-markdown/vim-instant-markdown', { 'for': 'markdown', 'do': 'npm install' }
  Plug 'diepm/vim-rest-console'
  Plug 'tpope/vim-dadbod'
  Plug 'kristijanhusak/vim-dadbod-ui'

  # AI
  Plug 'github/copilot.vim'
  Plug 'TabbyML/vim-tabby'

  # Tests / debug
  Plug 'vim-test/vim-test'
  Plug 'vim-vdebug/vdebug'

  plug#end()
endif
