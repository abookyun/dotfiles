" Rex version of vim-tmux-navigator, for vim and nvim.
" ctrl+hjkl moves between splits. At the edge of the screen it moves Rex
" focus to the next pane. rex/init.lua sends these keys here only when
" vim is the foreground process in the pane.
"
" nvim sources this file from lua/plugins/tmux-navigator.lua.

" Inside tmux, vim-tmux-navigator already does this
if exists('g:loaded_rex_navigator') || empty($REX_BLOCK) || !empty($TMUX)
  finish
endif
let g:loaded_rex_navigator = 1

function! s:Navigate(wincmd, direction) abort
  let l:win = winnr()
  execute 'wincmd ' . a:wincmd
  if winnr() != l:win
    return
  endif
  call system('rex focus --wrap ' . a:direction)
endfunction

function! s:Map() abort
  nnoremap <silent> <C-h> :<C-u>call <SID>Navigate('h', 'left')<CR>
  nnoremap <silent> <C-j> :<C-u>call <SID>Navigate('j', 'down')<CR>
  nnoremap <silent> <C-k> :<C-u>call <SID>Navigate('k', 'up')<CR>
  nnoremap <silent> <C-l> :<C-u>call <SID>Navigate('l', 'right')<CR>
endfunction

" vim-tmux-navigator maps the same keys when it loads. Map again on VimEnter
" so these win, whatever order the plugins load in.
call s:Map()
augroup rex_navigator
  autocmd!
  autocmd VimEnter * call s:Map()
augroup END
