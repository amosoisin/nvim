call ddc#custom#patch_global('ui', 'native')

call ddc#custom#patch_global('sources', [
			\ 'yank',
			\ 'lsp',
			\ 'file',
			\ 'around', 
			\ ])

call ddc#custom#patch_global('sourceOptions', {
	\ 'lsp': {
	\	'mark': 'lsp',
	\	},
	\ 'file': {'mark': 'F'},
	\ 'around': {'mark': 'A'},
	\ 'yank': {'mark': 'Y'},
	\ })

call ddc#custom#patch_global('sourceOptions', {
	\ '_': {
	\	'matchers': ['matcher_head'],
	\	'sorters': ['sorter_rank']
	\	},
	\ })

call ddc#custom#patch_global('sourceParams', #{
	\ lsp: #{
	\	snippetEngine: denops#callback#register({
	\		  body -> vsnip#anonymous(body)
	\	}),
	\	enableResolveItem: v:true,
	\	enableAdditionalTextEdit: v:true,
	\	}
	\ })

" <TAB>: completion.
inoremap <silent><expr> <TAB>
\ pumvisible() ? '<C-n>' :
\ (col('.') <= 1 <Bar><Bar> getline('.')[col('.') - 2] =~# '\s') ?
\ '<TAB>' : ddc#map#manual_complete()

" <S-TAB>: completion back.
inoremap <expr><S-TAB>  pumvisible() ? '<C-p>' : '<C-h>'

" Use ddc.
call ddc#enable()
