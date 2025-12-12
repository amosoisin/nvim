autocmd BufNewFile,BufRead *.htm set filetype=html
autocmd BufNewFile,BufRead *.action set filetype=sh


autocmd VimEnter * nested if @% == '' && s:GetBufByte() == 0 | set filetype=sh | endif
function! s:GetBufByte()
	let byte = line2byte(line('$') + 1)
	if byte == -1
		return 0
	else
		return byte - 1
	endif
endfunction
" 
" autocmd BufRead,BufNewFile * nested if @% !~ '\.' && getline(1) !~ '^#!.*' | set filetype=sh | endif

" autocmd BufRead,BufNewFile * nested if expand('%:t') == 'Makefile' | set filetype=make | endif
