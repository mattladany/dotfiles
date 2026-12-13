" ==============================================================================
" .vimrc by mattladany {{{
" ==============================================================================

" }}}
" ==============================================================================
" General Settings {{{
" ==============================================================================

set number
set colorcolumn=80
set visualbell

" Color Settings
syntax enable
set background=dark
let g:hybrid_custom_term_colors=256
" silent! so a machine without the color files still starts cleanly
silent! colorscheme hybrid "hybrid.vim colors
"let g:solarized_termcolors=256
"colorscheme solarized "solarized.vim colors

" Default tab settings
set tabstop=4
set softtabstop=-1
set shiftwidth=4
set expandtab
set autoindent

" Search settings (smartcase only works together with ignorecase)
set ignorecase
set smartcase
set hlsearch
hi search cterm=NONE ctermfg=black ctermbg=LightGreen

" Statusline settings
set laststatus=2

" Backspace
set backspace=indent,eol,start

" }}}
" ==============================================================================
" Mappings {{{
" ==============================================================================

" Escape
inoremap jk <Esc>

" Visual from Insert mode
inoremap vv <Esc>v

"***** Comment/uncomment selected lines *****

" Ruby, Bash, etc. comments (#)
vnoremap <silent> #   :norm i#<CR>
vnoremap <silent> -#  :s/^#//<CR>:noh<CR>

" Vim comments (")
vnoremap <silent> "   :norm i"<CR>
vnoremap <silent> -"  :s/^"//<CR>:noh<CR>

" Haskell comments (--)
vnoremap <silent> --  :norm i--<CR>
vnoremap <silent> --- :s/^--//<CR>:noh<CR>

" Java, C, C++, etc. comments (//)
vnoremap <silent> /   :norm i//<CR>
"vnoremap <silent> -/ :s/^////<CR>:noh<CR> "TODO: get remove // to work

" Delete first or first two chars per-line in the selected text
vnoremap <silent> nx :norm x<CR>
vnoremap <silent> nxx :norm xx<CR>

" Unhighlight text (most terminals send Ctrl-/ as Ctrl-_)
nnoremap <C-/> :nohl<CR>
nnoremap <C-_> :nohl<CR>

" Searching
inoremap <C-f> <Esc>/
noremap <C-f> <Esc>/

" Saving/quiting in insert
inoremap <C-s> <Esc>:w<CR>i
inoremap <C-q> <Esc>:q<CR>

" Format code
inoremap <F2> <Esc>gg=Gi
noremap <F2> gg=G

" Quicker window navigations (Note: <C-j> gets overridden by my .tmux.conf's prefix)
noremap <silent> <C-h> <C-w>h
noremap <silent> <C-j> <C-w>j
noremap <silent> <C-k> <C-w>k
noremap <silent> <C-l> <C-w>l

" :s to :split
noremap :s<Space> :split<Space>

" ; to :
nmap ; :

" ********** Enclosing characters **********
" TODO: when there's only (), <>, etc., and you backspace (, delete both.

" Function to be called when entering closing characters
function! SkipClosing(char)
    return strpart(getline('.'), col('.')-1, 1) == a:char ? "\<Right>" : a:char
endf

" Semicolons ;
inoremap <expr> ;   SkipClosing(';')

" Braces {}
inoremap {          {}<Left>
inoremap <expr> }   SkipClosing('}')
inoremap {<CR>      {<CR>}<Esc>O<Tab>
inoremap {{         {
inoremap {}         {}

" Parentheses ()
inoremap (          ()<Left>
inoremap <expr> )   SkipClosing(')')

" Brackets []
inoremap [          []<Left>
inoremap <expr> ]   SkipClosing(']')

"TODO: single quotes
"inoremap '          ''<Left>
"inoremap <expr> '   SkipClosing('\'')


" Double quotes " TODO: Get the first mapping below to work.
inoremap "          ""<Left>
inoremap <expr> "   SkipClosing('"')

" Avoiding mis-typing :wq, :w, and :
command! W  w
command! Wq wq
command! WQ wq

" }}}
" ==============================================================================
" Plugins {{{
" ==============================================================================

" Installing vim-plug if it is not already installed.
if empty(glob('~/.vim/autoload/plug.vim'))
    silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
        \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')

Plug 'vim-airline/vim-airline' " statusline
Plug 'vim-airline/vim-airline-themes' " statusline color themes
Plug 'tpope/vim-fugitive' " git integration
Plug 'tomasiser/vim-code-dark' " theme used for vim-airline
Plug 'preservim/nerdtree' " vim file explorer
Plug 'tpope/vim-obsession' " saving sessions through restart
Plug 'neovimhaskell/haskell-vim' " haskell vim settings
Plug 'mattn/calendar-vim' " open a vim calendar
Plug 'tmux-plugins/vim-tmux' " .tmux.conf syntax highlighting and shortcuts
Plug 'vim-latex/vim-latex' " latex vim syntax highlighting

call plug#end()

" Powerline symbols (needs a Powerline or Nerd Font in the terminal)
let g:airline_powerline_fonts = 1

" Airline settings
" TODO: Changing the layout for section z of airline
let g:airline_section_x = "%{ObsessionStatus()}"
let g:airline#extensions#tabline#enabled = 1
let g:airline_theme = 'codedark' " theme

" PlugInstall shortcut
command! PI PlugInstall

" NERDTree shortcut
command! NT NERDTree

" Calendar shortcut
command! C Calendar

" }}}
" ==============================================================================
" Persistent Undo/Redo {{{
" ==============================================================================

if has('persistent_undo')
    let s:undoDir = expand('~/.vim/undo')
    if !isdirectory(s:undoDir)
        call mkdir(s:undoDir, 'p')
    endif
    let &undodir = s:undoDir
    set undofile
endif

" }}}
" ==============================================================================
" File-specific Options {{{
" ==============================================================================

" In a group that's cleared first, so re-sourcing this file doesn't add
" duplicate autocommands
augroup vimrc_filetypes
    autocmd!
    autocmd FileType text               call SetTextOptions()
    autocmd FileType java               call SetJavaOptions()
    autocmd FileType c,cpp              call SetSystemOptions()
    autocmd FileType ruby               call SetRubyOptions()
    autocmd FileType html,xml,xslt,yaml call SetMarkupOptions()
    autocmd FileType haskell            call SetFunctionalPLOptions()
    autocmd FileType bash,sh            call SetBashOptions()
    autocmd FileType conf,vim,rust      call SetIndentFour()
augroup END

function! SetIndentTwo()
    setlocal sw=2 ts=2
endf

function! SetIndentFour()
    setlocal sw=4 ts=4
endf

function! SetBashOptions()
    call SetIndentTwo()
endf

function! SetRubyOptions()
    call SetIndentTwo()
endf

" Mappings below use <buffer> so they only apply to files of that type
function! SetMarkupOptions()
    call SetIndentTwo()
    inoremap <buffer> < <><Left>
    inoremap <buffer> <expr> > SkipClosing('>')
endf

function! SetTextOptions()
    call SetIndentFour()
endf

function! SetJavaOptions()
    call SetIndentFour()

    " Shortcut for the basic java print statement
    inoremap <buffer> sout<CR> System.out.println();<Left><Left>

    " Shortcut for the main() function
    imap <buffer> main<CR> public static void main(String[] args) {<CR>

    "**** Javadoc comments ****
    " Function.
    inoremap <buffer> /**<CR> /**<CR><CR><BS>/<Up><Space>
    imap <buffer> jf /**<CR>

    " Class
    inoremap <buffer> /**c /**<CR><CR>@author Matt Ladany<CR>@version 1.0<CR>/<Up><Up><Up><Space>
    imap <buffer> jc /**c

    " General
    inoremap <buffer> /*<Space> /*  */<Left><Left><Left>
endf

function! SetSystemOptions()
    call SetIndentTwo()
endf

function! SetFunctionalPLOptions()
    call SetIndentTwo()
endf
" }}}
" ==============================================================================
