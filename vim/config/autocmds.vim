vim9script

# ---------- Autocmds (from lua/config/autocmds.lua) ----------
augroup spell_everywhere
  autocmd!
  autocmd FileType * {
    if &buftype ==# ''
      setlocal spell
    endif
  }
augroup END

augroup markdown_safe_foldmethod
  autocmd!
  autocmd FileType markdown setlocal foldmethod=indent
augroup END

# Continuous auto-revert
augroup continuous_checktime
  autocmd!
  autocmd CursorHold,CursorHoldI,FocusGained,BufEnter * {
    if &buftype ==# '' && !empty(bufname('%'))
      silent! checktime
    endif
  }
augroup END

# Trim trailing whitespace on save (skip meaningful-whitespace filetypes and autosaves)
augroup trim_whitespace
  autocmd!
  autocmd BufWritePre * {
    if get(b:, 'autosaving', 0)
      return
    endif
    if index(['markdown', 'diff', 'gitsendemail', 'mail'], &filetype) >= 0
      return
    endif
    var view = winsaveview()
    keeppatterns :%s/\s\+$//e
    winrestview(view)
  }
augroup END

# Auto-save visited buffers (debounced)
var autosave_timers: dict<number> = {}
def AutosaveEligible(bufnr: number): bool
  if !bufexists(bufnr)
    return false
  endif
  if getbufvar(bufnr, '&buftype') !=# ''
    return false
  endif
  if !getbufvar(bufnr, '&modifiable') || !getbufvar(bufnr, '&modified')
    return false
  endif
  var name = bufname(bufnr)
  return !empty(name) && filereadable(name) == 1
enddef

def CancelAutosave(bufnr: number)
  var key = string(bufnr)
  if has_key(autosave_timers, key)
    silent! timer_stop(autosave_timers[key])
    remove(autosave_timers, key)
  endif
enddef

def DoAutosave(bufnr: number)
  CancelAutosave(bufnr)
  if !AutosaveEligible(bufnr)
    return
  endif
  setbufvar(bufnr, 'autosaving', 1)
  var cur = bufnr('%')
  try
    if cur == bufnr
      silent! noautocmd update
    elseif bufwinnr(bufnr) > 0
      execute ':' .. bufwinnr(bufnr) .. 'wincmd w'
      silent! noautocmd update
      execute ':' .. bufwinnr(cur) .. 'wincmd w'
    else
      execute 'silent! keepalt buffer ' .. bufnr
      silent! noautocmd update
      execute 'silent! keepalt buffer ' .. cur
    endif
  catch
  endtry
  if bufexists(bufnr)
    setbufvar(bufnr, 'autosaving', 0)
  endif
enddef

def ScheduleAutosave(bufnr: number)
  if !AutosaveEligible(bufnr)
    return
  endif
  CancelAutosave(bufnr)
  autosave_timers[string(bufnr)] = timer_start(5000, (_) => DoAutosave(bufnr))
enddef

augroup auto_save_visited
  autocmd!
  autocmd TextChanged,TextChangedI,InsertLeave * ScheduleAutosave(bufnr('%'))
  autocmd FocusLost,BufLeave * {
    var b = bufnr('%')
    CancelAutosave(b)
    if AutosaveEligible(b)
      setbufvar(b, 'autosaving', 1)
      try
        silent! noautocmd update
      catch
      endtry
      setbufvar(b, 'autosaving', 0)
    endif
  }
  autocmd BufDelete,BufWipeout * CancelAutosave(str2nr(expand('<abuf>')))
augroup END

# ---------- Session restore / *scratch* ----------
def SessionFile(): string
  var dir = expand('~/.vim/sessions')
  if !isdirectory(dir)
    mkdir(dir, 'p')
  endif
  var cwd = getcwd()
  var name = substitute(cwd, '[^A-Za-z0-9_.-]', '%', 'g')
  return dir .. '/' .. name .. '.vim'
enddef

def SaveSession()
  if argc() > 0
    return
  endif
  var f = SessionFile()
  execute 'silent! mksession! ' .. fnameescape(f)
enddef

def RestoreSessionOrScratch()
  if argc() > 0 || &diff
    return
  endif
  if line('$') > 1 || getline(1) !=# ''
    return
  endif
  if !empty(expand('%'))
    return
  endif
  var session = SessionFile()
  if filereadable(session)
    execute 'silent! source ' .. fnameescape(session)
    return
  endif
  setlocal buftype=nofile
  setlocal bufhidden=hide
  setlocal noswapfile
  setlocal filetype=lua
  setline(1, [
    '-- *scratch*',
    '-- This buffer is for text that is not saved to disk. Use it for notes or Lua.',
    '',
  ])
  setlocal nomodified
enddef

augroup session_restore
  autocmd!
  autocmd VimEnter * RestoreSessionOrScratch()
  autocmd VimLeavePre * SaveSession()
augroup END
