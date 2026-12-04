" ==============================================================================
" BASH
" ==============================================================================

setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal expandtab

setlocal commentstring=#\ %s

" Comprobar sintaxis
nnoremap <buffer> <F5> :!bash -n %<CR>

