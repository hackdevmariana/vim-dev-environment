" ==============================================================================
" PYTHON
" ==============================================================================

setlocal tabstop=4
setlocal shiftwidth=4
setlocal softtabstop=4
setlocal expandtab

setlocal textwidth=88
setlocal colorcolumn=88

" Comprobar sintaxis
nnoremap <buffer> <F5> :!python3 -m py_compile %<CR>

