set encoding=utf-8

filetype plugin indent on
syntax on
set noswapfile
set mouse=a
set clipboard=unnamedplus

set path+=**

set number
set relativenumber
set cursorline
set colorcolumn=80
set signcolumn=yes
set scrolloff=10
set splitright
set laststatus=2
set noshowmode

function! LspProgressStatus() abort
  let progress = get(g:, 'LspProgress', {})
  if empty(progress)
    return ''
  endif
  for info in values(progress)
    let label = !empty(get(info, 'title', '')) ? info.title : get(info, 'message', '')
    let text  = get(info, 'serverName', 'lsp')
    if !empty(label)
      let text .= ': ' . label
    endif
    if get(info, 'percentage', -1) >= 0
      let text .= ' ' . info.percentage . '%'
    endif
    return text
  endfor
  return ''
endfunction

function! StatuslineRight() abort
  let parts = []
  let lsp = LspProgressStatus()
  if !empty(lsp)
    call add(parts, lsp)
  endif
  if exists('*FugitiveHead') && !empty(FugitiveHead())
    call add(parts, FugitiveHead())
  endif
  return join(parts, '  ')
endfunction

set statusline=\ %f\ %m%r%h%w
set statusline+=%=
set statusline+=%{StatuslineRight()}
set statusline+=\ %l,%c\ %P
set wildmenu
set showmatch

set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent
set breakindent

set ignorecase
set smartcase
set incsearch
set hlsearch

set nowrap
set list
set listchars=tab:→\ ,space:·

set updatetime=250
set timeoutlen=300

if !isdirectory($HOME .. '/.vim/undodir')
    call mkdir($HOME .. '/.vim/undodir', 'p')
endif
set undofile
set undodir=~/.vim/undodir
