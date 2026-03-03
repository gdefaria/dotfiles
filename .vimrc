if has('termguicolors')
   set termguicolors
else
   set t_Co=256
endif

filetype plugin indent on
set autoindent
set smartindent

syntax on

" Move by visible lines
nnoremap j gj
nnoremap k gk
vnoremap j gj
vnoremap k gk

set wildmenu
set wildmode=longest,full
set wildoptions=pum

set complete+=kspell
set completeopt=menuone,longest
set shortmess+=c
inorema <C-Space> <C-n>
inoremap <C-@> <C-n> " handle terminals that send <C-@> for ctrl+space

set spelllang=pt_br,en
set nospell

set title
set splitbelow
set splitright

" esses dois são para trocar de buffer sem ficar salvando (descomente quando sentir necessidade)
"set confirm
"set hidden

set noerrorbells

set path=.,** " also search on subdirectories with :e
set noswapfile
set nobackup
set undodir=~/.vim/undodir
set undofile

set number
set relativenumber
set scrolloff=4
set cursorline

set nowrap

let &t_SI="\e[6 q"
let &t_EI="\e[2 q"

set list
set fillchars=vert:│,fold:-,eob:~,lastline:@
set listchars=trail:·

set expandtab
set tabstop=3
set softtabstop=3
set shiftwidth=3

set ignorecase
set smartcase
set incsearch
set hls
let @/ = "" " desmarcar busca anterior

colorscheme habamax
hi Normal guibg=NONE ctermbg=NONE
hi CursorLine guibg=#202025
hi VertSplit ctermbg=NONE guibg=NONE ctermfg=7 guifg=#c1c2d0
hi Visual ctermbg=252 ctermfg=NONE cterm=none

set clipboard=unnamed
