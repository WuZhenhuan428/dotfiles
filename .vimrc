" Normal config
syntax on
set number
set showmode
set showcmd
set ruler
set tags=.tags
set autochdir
set encoding=utf-8
:filetype plugin on

" Interface
set clipboard=unnamedplus
set nocompatible
set mouse=a

" Tab & Indent
set tabstop=4
set shiftwidth=4
set smarttab
set expandtab
set autoindent
set smartindent
set textwidth=80
set wrap
set wrapmargin=2

" distant between cursor and bottom
set sidescrolloff=15

" Search
set ignorecase
set smartcase
set showmatch
set hlsearch
set incsearch

" Backup
set backupdir=~/.vim/.backup//
set directory=~/.vim/.swap//
set undodir=~/.vim/.undo//
set backup
set writebackup
set swapfile
set undofile

" buzzer
set noerrorbells

" Backspace when INSERT
set backspace=indent,eol,start

" Relative distance
" :5j = 5 line down
set relativenumber

" Issue a prompt if file change outside
set autoread

" show all menu when use tab
set wildmenu
set wildmode=longest:list,full

" Netrw config
let g:netrw_liststyle = 3
let g:netrw_banner = 0
let g:netrw_winsize = 15

