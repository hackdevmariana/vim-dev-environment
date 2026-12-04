" ==============================================================================
" PHP
" ==============================================================================

setlocal tabstop=4
setlocal shiftwidth=4
setlocal softtabstop=4
setlocal expandtab

setlocal commentstring=//\ %s

" Comprobar sintaxis PHP
nnoremap <buffer> <F5> :!php -l %<CR>

