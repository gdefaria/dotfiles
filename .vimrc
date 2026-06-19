if has('termguicolors')
   set termguicolors
else
   set t_Co=256
endif

call plug#begin('~/.vim/plugged')
   " LSP support
   Plug 'prabirshrestha/vim-lsp'
   Plug 'mattn/vim-lsp-settings' " Automatically manages lsp server installation
   " Completion engine
   Plug 'prabirshrestha/asyncomplete.vim'

   " Connects vim-lsp to asyncomplete
   Plug 'prabirshrestha/asyncomplete-lsp.vim'

   Plug 'dracula/vim', { 'as': 'dracula' }
call plug#end()

colorscheme dracula

" Disable automatic completion
let g:asyncomplete_auto_popup = 0

" Trigger completion with Ctrl+Space
inoremap <expr> <C-Space> asyncomplete#force_refresh()
inoremap <expr> <C-@> asyncomplete#force_refresh()

" Map Tab to select items in the menu (Standard IDE behavior)
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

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

set spelllang=pt_br,en
set nospell

set title
set splitbelow
set splitright

set confirm
set hidden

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
let @/ = "" " unmark previous search highlight

hi Normal guibg=NONE ctermbg=NONE
hi CursorLine guibg=#202025
hi VertSplit ctermbg=NONE guibg=NONE ctermfg=7 guifg=#c1c2d0
hi Visual ctermbg=252 ctermfg=NONE cterm=none

set clipboard=unnamed
set nolist " hide indentation characters

" netrw
let g:netrw_banner = 0 " remove banner
let g:netrw_liststyle = 3
let g:netrw_winsize = 25
let g:netrw_browse_split = 4 " open buffer in previous window
nnoremap <C-b> :Vex!<CR>
