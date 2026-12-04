" ==============================================================================
" VIM 9.1 - ENTORNO DE DESARROLLO MULTILENGUAJE
" PHP | TypeScript | JavaScript | React | Nuxt | Bash | Python | Markdown
" ==============================================================================

" CONFIGURACIÓN GENERAL
set nocompatible
syntax on
filetype plugin indent on

set encoding=utf-8
set fileencoding=utf-8
set termguicolors
set background=dark

set cursorline
set showmatch
set showcmd
set ruler

set hidden
set confirm

set history=1000
set undolevels=1000

set nobackup
set nowritebackup

" NUMERACIÓN
set number
set relativenumber
set numberwidth=4

" INDENTACIÓN GENERAL
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smarttab
set autoindent
set smartindent

" BÚSQUEDA
set ignorecase
set smartcase
set hlsearch
set incsearch
set scrolloff=8
set sidescrolloff=5

" VENTANAS
set splitbelow
set splitright
set laststatus=2
set showtabline=2

" PERSISTENCIA
set undofile
set undodir=~/.vim/undo//
set swapfile
set directory^=~/.vim/swap//

" NAVEGACIÓN
set wildmenu
set wildmode=longest:full,full
set path+=**

" TECLA LÍDER
let mapleader = " "

" ATAJOS GENERALES
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>x :wq<CR>
nnoremap <leader>h :nohlsearch<CR>

" NAVEGACIÓN ENTRE VENTANAS
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" REDIMENSIONAR VENTANAS
nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" BUFFERS
nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

" NETRW - EXPLORADOR INTEGRADO
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 25
let g:netrw_browse_split = 4


" FZF - BÚSQUEDA
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fb :Buffers<CR>
nnoremap <leader>fg :Rg<CR>

" NERDTREE
nnoremap <leader>e :NERDTreeToggle<CR>

" GIT
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gd :Gdiffsplit<CR>
nnoremap <leader>gb :Git blame<CR>
nnoremap <leader>gl :Git log<CR>

" COC.NVIM - LSP
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> gi <Plug>(coc-implementation)

nnoremap <silent> K :call CocActionAsync('doHover')<CR>

nmap <leader>rn <Plug>(coc-rename)

nnoremap <leader>d :CocDiagnostics<CR>

nmap <silent> ]g <Plug>(coc-diagnostic-next)
nmap <silent> [g <Plug>(coc-diagnostic-prev)

nmap <leader>f <Plug>(coc-format)

" TERMINAL
nnoremap <leader>t :terminal<CR>
nnoremap <leader>T :botright 15split | terminal<CR>

" MARKDOWN
let g:vim_markdown_folding_disabled = 0
let g:vim_markdown_toc_autofit = 1

" APARIENCIA
set colorcolumn=100

" ==============================================================================
" PLUGINS
" ==============================================================================

call plug#begin('~/.vim/plugged')

" Explorador
Plug 'preservim/nerdtree'
Plug 'airblade/vim-rooter'

" Búsqueda
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Git
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" Productividad
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'

" Autocompletado
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Markdown
Plug 'godlygeek/tabular'
Plug 'preservim/vim-markdown'
Plug 'preservim/vim-pencil'

" Apariencia
Plug 'vim-airline/vim-airline'

call plug#end()

" ==============================================================================
" CONFIGURACIÓN NERDTREE
" ==============================================================================

" Ancho del explorador
let g:NERDTreeWinSize = 30

" Ocultar archivos de ayuda
let NERDTreeMinimalUI = 1

" Mostrar archivos ocultos
let g:NERDTreeShowHidden = 1

" No mostrar archivos swap
let g:NERDTreeIgnore = ['\.swp$', '\.bak$']

" Abrir NERDTree automáticamente al iniciar Vim
autocmd VimEnter * NERDTree

" Si no quedan archivos abiertos, cerrar Vim al cerrar NERDTree
autocmd bufenter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" Atajo para mostrar/ocultar
nnoremap <F2> :NERDTreeToggle<CR>

" ==============================================================================
" RATÓN Y PORTAPAPELES DEL SISTEMA
" ==============================================================================

set mouse=a

" Copiar selección visual al portapapeles
if executable('xclip')
    vnoremap <leader>y :'<,'>w !xclip -selection clipboard<CR><CR>
    nnoremap <leader>p :r !xclip -selection clipboard -o<CR>
elseif executable('wl-copy') && executable('wl-paste')
    vnoremap <leader>y :'<,'>w !wl-copy<CR><CR>
    nnoremap <leader>p :r !wl-paste<CR>
endif


