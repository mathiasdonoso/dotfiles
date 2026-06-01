let s:plugin_dir = expand('~/.vim/plugged')

function! s:ensure(repo)
  let name = split(a:repo, '/')[-1]
  let path = s:plugin_dir . '/' . name
  
  if !isdirectory(path)
    if !isdirectory(s:plugin_dir)
      call mkdir(s:plugin_dir, 'p')
    endif
    execute '!git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(path)
  endif
  
  execute 'set runtimepath+=' . fnameescape(path)
endfunction

call s:ensure('tpope/vim-sensible')
call s:ensure('tpope/vim-commentary')
call s:ensure('tpope/vim-fugitive')
call s:ensure('ayu-theme/ayu-vim')
call s:ensure('junegunn/fzf')
call s:ensure('junegunn/fzf.vim')

if executable('elixir')
    call s:ensure('elixir-editors/vim-elixir')
endif

if v:version >= 900
    call s:ensure('yegappan/lsp')
endif


