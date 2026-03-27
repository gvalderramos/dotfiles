" Extensions
let g:coc_global_extensions = [
\ 'coc-pyright',
\ 'coc-clangd'
\ ]

" Go to definition
nnoremap <silent> gd <Plug>(coc-definition)

" Show docs
nnoremap <silent> K :call CocActionAsync('doHover')<CR>

" Rename
nnoremap <leader>rn <Plug>(coc-rename)