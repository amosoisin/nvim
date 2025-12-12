" replace key
nnoremap : ;
nnoremap ; :

" remove highlight
nnoremap <Esc><Esc> :nohlsearch<CR>

" Buffer <CTRL+j> or <CTRL+k> で移動する
nnoremap <silent> <C-h> :bprev<CR>
nnoremap <silent> <C-l> :bnext<CR>

inoremap <silent> jj <Esc>
