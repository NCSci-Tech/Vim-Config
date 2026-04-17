" GENERAL SETTINGS
set nocompatible
filetype plugin indent on
syntax enable

set number relativenumber
set scrolloff=8
set sidescrolloff=8

set tabstop=4
set shiftwidth=4
set expandtab
set smartindent

set hidden
set noswapfile

set incsearch
set hlsearch
set ignorecase
set smartcase

set splitbelow
set splitright
set laststatus=2
set showcmd
set wildmenu
set wildmode=longest:full,full
set completeopt=menuone,noinsert,noselect
set shortmess+=c
set updatetime=300

" PLUGINS (vim-plug)
call plug#begin('~/.vim/plugged')

Plug 'prabirshrestha/vim-lsp'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'mattn/vim-lsp-settings'
Plug 'tpope/vim-surround'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

call plug#end()

" COLORSCHEME
set background=dark

" LSP SETTINGS
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_highlights_enabled = 1
let g:lsp_diagnostics_signs_enabled = 1
let g:lsp_diagnostics_signs_error   = {'text': '✗'}
let g:lsp_diagnostics_signs_warning = {'text': '⚠'}
let g:lsp_diagnostics_signs_hint    = {'text': '➤'}
let g:lsp_document_highlight_enabled = 1
let g:lsp_inlay_hints_enabled = 1   " requires vim-lsp >= 0.4 and a capable server

" Uncomment to debug LSP
" let g:lsp_log_verbose = 1
" let g:lsp_log_file = expand('~/.vim/vim-lsp.log')

" ASYNCOMPLETE SETTINGS
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 0   " we set completeopt manually above
let g:asyncomplete_popup_delay = 200

" Tab to cycle completions, S-Tab to go back
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR>    pumvisible() ? asyncomplete#close_popup() : "\<CR>"

" LSP KEYMAPS
function! s:on_lsp_buffer_enabled() abort
    setlocal omnifunc=lsp#complete
    setlocal signcolumn=yes

    nmap <buffer> gd         <plug>(lsp-definition)
    nmap <buffer> gr         <plug>(lsp-references)
    nmap <buffer> gi         <plug>(lsp-implementation)
    nmap <buffer> gt         <plug>(lsp-type-definition)
    nmap <buffer> K          <plug>(lsp-hover)
    nmap <buffer> <leader>rn <plug>(lsp-rename)
    nmap <buffer> <leader>ca <plug>(lsp-code-action)
    nmap <buffer> <leader>f  <plug>(lsp-document-format)
    nmap <buffer> [d         <plug>(lsp-previous-diagnostic)
    nmap <buffer> ]d         <plug>(lsp-next-diagnostic)
    nmap <buffer> <leader>d  <plug>(lsp-document-diagnostics)
endfunction

augroup lsp_install
    au!
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

" GENERAL KEYMAPS
let mapleader = " "

" Clear search highlight
nnoremap <leader>h :nohlsearch<CR>

" FZF
nnoremap <leader>p :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :Rg<CR>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Keep visual selection when indenting
vnoremap < <gv
vnoremap > >gv

" Move selected lines up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Center cursor after jumps
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" FILETYPE OVERRIDES
augroup filetype_overrides
    au!
    autocmd FileType python setlocal tabstop=4 shiftwidth=4 expandtab
    autocmd FileType c,cpp  setlocal tabstop=4 shiftwidth=4 noexpandtab
    autocmd FileType asm    setlocal tabstop=8 shiftwidth=8 noexpandtab
augroup END
