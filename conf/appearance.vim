set termguicolors

"colorscheme atom-dark-256
"colorscheme molokai
"colorscheme badwolf
"colorscheme hybrid
"colorscheme rose-pine
"colorscheme rose-pine-moon
"colorscheme onedark
"colorscheme sonokai     "High Contrast & Vivid Color Scheme based on Monokai Pro
"colorscheme github_dark_dimmed
colorscheme dracula-soft
source ~/.config/nvim/plugin_conf/dracula-soft.vim
"colorscheme cyberdream
"source ~/.config/nvim/plugin_conf/cyberdream.vim

"hi NonText    ctermbg=None ctermfg=59 guibg=NONE guifg=None
"hi SpecialKey ctermbg=None ctermfg=59 guibg=NONE guifg=None

set number
set t_Co=256
set list
set listchars=tab:»-,trail:-,eol:↲,extends:»,precedes:«,nbsp:%
set laststatus=3

" treesitter
lua <<EOF
require'nvim-treesitter.configs'.setup {
  highlight = {
    enable = true,              -- false will disable the whole extension
  },
}
EOF

if (&term =~ '^xterm' && &t_Co == 256)
     set t_ut= | set ttyscroll=1
endif
set termguicolors
let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
