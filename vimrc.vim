" =========================
" KEY MAPPINGS TO FUNCTION !!! 
" These mappings are located in there respective configuration file
" where the function itself is defined.
" NOTE: some short cuts might even overlap
" =========================

let mapleader = ','             " Remap the Leader to comma

" Command to list all functions defined in *.vim files under g:vim_rc_dir
command! ListMyFuncs execute 'vimgrep /^function/ ' . g:vim_rc_dir . '/*.vim' | copen

set hidden	                     " Switch buffers without forced save — fits your tab workflow
set ttimeoutlen=50	             " Faster Escape response in terminal

set nostartofline                " keep the cursor at line end when paging up


" =========================
" KEYBOARD MAPPING
" =========================

" Keyboard and search
nnoremap    /               /\v
cnoremap    %s/             %s/\v
noremap     ä               <C-]>                                       " Settings for german keyboard; follow links
" Remap visual block mode to not interfere with windows paste
nnoremap    vv              <C-v>|

nnoremap    <TAB>           gt|                                         " Circle through tabs; TODO: can this bestricted to netrw?
nnoremap    <S-TAB>         gT|

" Autcompletion short cuts
" Escape by jj
inoremap    jj              <Esc>
noremap     qq              q:
noremap     qs              q/
" Do not jump after highlight search
nnoremap    *               *``
nnoremap    #               #``

nnoremap    gf              <C-w>gf                                     " Open file under cursor in a new tab

execute     'nnoremap       ;r       :source ' . g:vim_rc_file|         " Quick saving and loading of config files

tnoremap    -e              <C-\><C-n><C-w>w                            " Exit terminal mode keep tab open and switch to other window
tnoremap    -q              <C-\><C-n>:q!<CR>                           " Exit terminal mode and close terminal
nnoremap    -vv             :tab terminal<CR>|                          " Open vertical terminal
nnoremap    -T              :tabnew<CR>|                                " Open new Tab
nnoremap    -w              <C-w><C-w>                                  " Circle window
nnoremap    -q              :q<CR>                                      " Close window
if has('clipboard')
    nnoremap -nn :let @* = expand('%')<CR>
else
    nnoremap -nn :let @" = expand('%:p')<CR>
endif

nnoremap <expr> <Enter> (&buftype ==# '') ? 'o<ESC>' : '<Enter>'|       " Add new line by {Enter}; except in special buffers

set runtimepath+=~/awagner1/.vim

" =========================
" FILE TYPE SETTINGS AND SYNTAX
" =========================

" filetype on                                         " Enable type file detection.
" filetype plugin on                                  " Enable plugins and load plugin for the detected file type.
" filetype indent on                                  " Load an indent file for the detected file type.
filetype plugin indent on
set isfname+=32                                       " Add Space as possible part of a filename

" Syntax and colors
syntax on                                           " Set syntax on and color scheme
execute 'colorscheme ' . g:color_scheme            |" Set color scheme based on ~/.vimrc setting

augroup MyAutocommands
    autocmd!
    execute 'autocmd FileType   access_log  source ' . g:vim_rc_dir . '/access_log.vim'
    autocmd BufRead,BufNewFile  access*         set filetype=access_log
    autocmd BufRead,BufNewFile  platform*       set filetype=platform_log
    autocmd BufRead,BufNewFile  *.vim           set filetype=vim
    autocmd VimEnter,BufNewFile,BufRead * if &filetype == 'sql' | setlocal commentstring=--\ %s | endif
    autocmd VimEnter,BufNewFile,BufRead * if &filetype == 'c'   | setlocal commentstring=//\ %s | endif
augroup END

autocmd BufEnter * if empty(getcmdwintype())
      \ | checktime
      \ | endif

augroup GlobalMatches
    autocmd!
    autocmd WinEnter * call RestoreMatches()
augroup END

" =========================
" NETRW SETTINGS
" =========================

let g:netrw_preview   = 1
let g:netrw_liststyle = 0
let g:netrw_winsize   = 30
let g:netrw_keepdir   = 0

let g:netrw_browsex_viewer = 'terminal'


" =========================
" INDENTATION AND TABS | DISPLAY SETTINGS
" =========================

set expandtab                                       " Use spaces instead of tabs
set tabstop=4                                       " Number of spaces a tab counts for
set shiftwidth=4                                    " Number of spaces to use for each step of (auto)indent
set showbreak=↪\                                    " Show a line break indicator

set hlsearch                                        " Highlight search results
set incsearch                                       " Incremental search while typing
set showcmd                                         " Show partial commands in status line
set matchpairs+=<:>                                 " Add < > to matching pairs
set wildmode=longest,list                           " List all matches without completing, then each full match
set number                                          " Show line numbers
set clipboard=unnamedplus                           " Use system clipboard
set timeoutlen=500                                  " Slightly longer timeout improves shifted leader combos like ,B

set cursorline
highlight CursorLine term=standout cterm=bold ctermbg=0
highlight ColorColumn term=bold cterm=bold ctermbg=1

set title

set scrolloff=0

" =========================
" FILE MANAGEMENT
" =========================

" set viminfo='50,n~/awagner1/.viminfo   "unset; behaviour is inconsistent             " Set my personal .viminfo file
execute 'set viminfofile=' . g:vim_info_file       |" Set the viminfo for me
set viminfo='50,<50,:100,/100,s10,h                |" Override system viminfo settings
set undofile                                        " Enable persistent undo
set undodir=~/awagner1/.vim/undodir                 " Set undo directory location
set undolevels=100                                  " Maximum number of changes that can be undone.

set autoread                                        " Auto-reload files changed outside vim

" FINDING FILES
set path+=**                                        " Search recursively in subdirectories
set wildmenu                                        " Enhanced command-line completion

" =========================
" TABLINE
" =========================

highlight TabLineSel ctermfg=white ctermbg=blue
highlight TabLine    ctermfg=black ctermbg=yellow

" =========================
" STATUSLINE
" =========================

set laststatus=2
set noshowmode

" Custom statusline
set statusline=
set statusline+=%#TabLineFill#\ \|MODE:
set statusline+=%#StatusLineTerm#\%{(mode()=='n')?'\NORMAL\ ':''}
set statusline+=\%{(mode()=='i')?'\INSERT\ ':''}
set statusline+=\%{(mode()=='v')?'\VISUAL\ ':''}
set statusline+=\%{(mode()=='V')?'\V-LINE\ ':''}
set statusline+=\%{(mode()=='^V')?'\V-BLOCK\ ':''}
set statusline+=\%{(mode()=='R')?'\REPLACE\ ':''}
set statusline+=\%{(mode()=='Rv')?'\V-REPLACE\ ':''}
set statusline+=\%{(mode()=='c')?'\COMMAND\ ':''}
set statusline+=\%{(mode()=='t')?'\TERMINAL\ ':''}
set statusline+=\%{mode()} " only to find the return values of mode()
set statusline+=%#TabLineFill#\ \|FILE:\
set statusline+=%#StatusLineTerm#\%{hostname()}
set statusline+=:\%F
set statusline+=%#TabLineFill#\
set statusline+=%m
set statusline+=%=
set statusline+=%#WarningMsg#%{&paste?'PASTE':''}
set statusline+=%#TabLineFill#
set statusline+=\ %y
set statusline+=%#TabLineFill#
set statusline+=\ %{&fileencoding?&fileencoding:&encoding}
set statusline+=\ [%{&fileformat}\]
set statusline+=\ [%c/%{col('$')}]
set statusline+=\ [%l/%L]

" ============================================================
" Rename tabs to show tab number.
" (Based on http://stackoverflow.com/questions/5927952/whats-implementation-of-vims-default-tabline-function)
if exists("+showtabline")
    function! MyTabLine()
        let s = ''
        let wn = ''
        let t = tabpagenr()
        let i = 1
        while i <= tabpagenr('$')
            let buflist = tabpagebuflist(i)
            let winnr = tabpagewinnr(i)
            let s .= '%' . i . 'T'
            let s .= (i == t ? '%1*' : '%2*')
            let s .= ' '
            let wn = tabpagewinnr(i,'$')

            let s .= '%#TabNum#'
            let s .= i
            " let s .= '%*'
            let s .= (i == t ? '%#TabLineSel#' : '%#TabLine#')
            let bufnr = buflist[winnr - 1]
            let file = bufname(bufnr)
            let buftype = getbufvar(bufnr, 'buftype')

            " If the buffer is netrw (filetype or name), show NETRW as tab name
            let filetype = getbufvar(bufnr, '&filetype')
            if filetype == 'netrw' || file =~# '\/netrw\/'
                let file = 'NETRW'
            else
                if buftype == 'nofile'
                    if file =~ '\/.'
                        let file = substitute(file, '.*\/\ze.', '', '')
                    endif
                else
                    let file = fnamemodify(file, ':p:t')
                endif
            endif

            if file == ''
                let file = '[No Name]'
            endif
            " Add modified indicator
            let modified = getbufvar(bufnr, '&modified') ? '[+] ' : ''
            let s .= ' ' . modified . file . ' '
            let i = i + 1
        endwhile
        let s .= '%T%#TabLineFill#%='
        let s .= (tabpagenr('$') > 1 ? '%999XX' : 'X')
        return s
    endfunction
    set stal=2
    set tabline=%!MyTabLine()
    set showtabline=1
    highlight link TabNum Special
endif


" ============================================================
" Python function <- this works
function! IcecreamInitialize()
python3 << EOF
class StrawberryIcecream:
    def __call__(self):
        print('EAT ME')
ice = StrawberryIcecream()
ice()
EOF
endfunction


