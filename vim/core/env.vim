" Append safely
function! AppendEnv(var, value)
    if empty*$[a:var]
        let $[a:var] = a:value
    else
        let $[a:var] .= ':' . a:value
    endif
endfunction

" call AppendEnv('PYTHONPATH', '/my/python/libs')
" call AppendEnv('LD_LIBRARY_PATH', '/my/cpp/libs')