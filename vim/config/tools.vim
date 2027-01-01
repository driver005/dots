vim9script

# ---------- Tools / tasks / AI / test / debug ----------
# Quickfix / tasks
g:asyncrun_open = 6
nnoremap <silent> <leader>oo :copen<CR>
nnoremap <silent> <leader>oq :cclose<CR>
nnoremap <leader>or :AsyncRun 
nnoremap <silent> ]q :cnext<CR>
nnoremap <silent> [q :cprev<CR>

# Tagbar / outline
nnoremap <silent> <leader>so :TagbarToggle<CR>

# Markdown preview (instant-markdown.vim)
g:instant_markdown_slow = 0
g:instant_markdown_autostart = 0
g:instant_markdown_mathjax = 1
nnoremap <silent> <leader>mp :InstantMarkdownPreview<CR>
nnoremap <silent> <leader>mP :InstantMarkdownStop<CR>

# Copilot / Tabby
g:copilot_no_tab_map = true
imap <silent><script><expr> <C-l> copilot#Accept("\<C-l>")
nnoremap <silent> <leader>ct :Copilot panel<CR>
nnoremap <silent> <leader>cT :Tabby<CR>

# Tests
nmap <silent> <leader>tt :TestNearest<CR>
nmap <silent> <leader>tT :TestFile<CR>
nmap <silent> <leader>ts :TestSuite<CR>
nmap <silent> <leader>tl :TestLast<CR>

# Debug (vdebug)
g:vdebug_keymap = {
  'run': '<F5>',
  'close': '<F6>',
  'detach': '<F7>',
  'set_breakpoint': '<F9>',
  'step_over': '<F10>',
  'step_into': '<F11>',
  'step_out': '<S-F11>',
  'get_context': '<F12>',
  'eval_under_cursor': '<F8>',
}
nnoremap <silent> <leader>dd :VdebugStart<CR>

# Convenience
command! VimrcReload execute 'source ' .. fnameescape(expand('~/dots/vim/vimrc'))
command! VimrcEdit edit ~/dots/vim/vimrc
