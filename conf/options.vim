function! Set2extab()
	set expandtab
	set tabstop=2
	set shiftwidth=2
endfunction

function! Set4extab()
	set expandtab
	set tabstop=4
	set shiftwidth=4
endfunction

function! Set8noextab()
	set noexpandtab
	set tabstop=8
	set shiftwidth=8
endfunction

call Set4extab()

augroup fileTypeIndent
    autocmd!
    autocmd BufNewFile,BufRead *.c call Set8noextab()
    autocmd BufNewFile,BufRead *.py call Set4extab()
    autocmd BufNewFile,BufRead *.html call Set2extab()
    autocmd BufNewFile,BufRead *.js call Set2extab()
augroup END

set smarttab

set hlsearch
set wrapscan
set ignorecase
set smartcase
set incsearch

set nobackup
set noswapfile
set autoread
set hidden
set showcmd

set mouse=

set fileformats=unix,dos,mac
set fileencodings=utf-8,sjis,euc-jp,default

let b:match_words = &matchpairs . ',begin:end'

" grep設定
autocmd QuickFixCmdPost *grep* cwindow
set grepprg=internal

set path=$PWD/**

set spell
set spelllang=en,cjk

let g:loaded_perl_provider = 0
let g:loaded_ruby_provider = 0
