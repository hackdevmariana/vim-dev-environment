" ==============================================================================
" MARKDOWN
" ==============================================================================

setlocal wrap
setlocal linebreak
setlocal nolist

setlocal spell
setlocal spelllang=es,en

setlocal textwidth=0
setlocal colorcolumn=

setlocal formatoptions-=t

setlocal conceallevel=2

" Activar/desactivar corrector ortografico
nnoremap <buffer> <F5> :setlocal spell!<CR>

