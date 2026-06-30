" I want to see the compiler's full rendered message (with `help:`/`note:`)
function! s:RustProcessDiags(diags) abort
    for diag in a:diags
        let data = get(diag, 'data', {})
        let rendered = type(data) == v:t_dict ? get(data, 'rendered', '') : ''
        if !empty(rendered)
            let diag.message = substitute(rendered, '\n\+$', '', '')
        elseif !empty(get(diag, 'relatedInformation', []))
            for ri in diag.relatedInformation
                let diag.message .= "\n" . get(ri, 'message', '')
            endfor
        endif
    endfor
    return a:diags
endfunction

" Syntax for the colored diagnostic popup, applied via `setlocal syntax=rustdiag`
function! s:RustDiagSyntax() abort
    syntax clear
    syntax match rustDiagError     /\v^error(\[E\d+\])?:/
    syntax match rustDiagWarning   /\v^warning:/
    syntax match rustDiagNote      /\v(^|\=\s*)note:/
    syntax match rustDiagHelp      /\v(^|\=\s*)help:/
    syntax match rustDiagLocation  /\v--\>.*$/
    syntax match rustDiagGutter    /\v^\s*\d*\s*\|/
    syntax match rustDiagCaret     /\v\^+/
    syntax match rustDiagUnderline /\v---+/
endfunction

autocmd Syntax rustdiag call s:RustDiagSyntax()

highlight default link rustDiagError     ErrorMsg
highlight default rustDiagWarning        ctermfg=214 guifg=#ffaf00
highlight default link rustDiagNote      MoreMsg
highlight default link rustDiagHelp      MoreMsg
highlight default link rustDiagLocation  Directory
highlight default link rustDiagGutter    LineNr
highlight default link rustDiagCaret     ErrorMsg
highlight default link rustDiagUnderline Directory

" Show the current line's Rust diagnostic in a popup colored like the rustc terminal output.
function! s:RustDiagPopup() abort
    let lnum = line('.')
    let diags = []
    for d in lsp#diag#GetDiagsForBuf()
        if lnum >= d.range.start.line + 1 && lnum <= d.range.end.line + 1
            call add(diags, d)
        endif
    endfor

    if empty(diags)
        LspDiagCurrent
        return
    endif

    " errors (severity 1) before warnings (2) before info/hint
    call sort(diags, {a, b -> get(a, 'severity', 1) - get(b, 'severity', 1)})

    let lines = []
    for d in diags
        if !empty(lines)
            call add(lines, '')
        endif
        call extend(lines, split(d.message, "\n", 1))
    endfor

    let winid = popup_atcursor(lines, #{
                \   moved: 'any',
                \   border: [],
                \   borderchars: ['═', '║', '═', '║', '╔', '╗', '╝', '╚'],
                \   padding: [0, 1, 0, 1],
                \   maxwidth: &columns - 4,
                \   wrap: v:true
                \ })
    call win_execute(winid, 'setlocal syntax=rustdiag')
endfunction

function! s:RustDiagMaps() abort
    nnoremap <silent> <buffer> gl :call <SID>RustDiagPopup()<CR>
    nnoremap <silent> <buffer> <leader>nd :LspDiag next \| call <SID>RustDiagPopup()<CR>
    nnoremap <silent> <buffer> <leader>pd :LspDiag prev \| call <SID>RustDiagPopup()<CR>
endfunction

autocmd FileType rust call s:RustDiagMaps()

if executable('rust-analyzer')
    let s:rustServer = #{
                \   name: 'rust-analyzer',
                \   filetype: ['rust'],
                \   path: 'rust-analyzer',
                \   args: [],
                \   processDiagHandler: function('s:RustProcessDiags')
                \ }
    autocmd User LspSetup call LspAddServer([s:rustServer])
endif
