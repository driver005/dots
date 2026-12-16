# Editing

Meow is selection first: select text, then run a command. Killing copies to the kill ring. Deleting with `S` leaves the kill ring alone.

<div class="diagram"><p class="diagram-title">Selection operators</p><div class="flow"><div class="node accent"><code>Selection</code><small>w, x, motion</small></div><span class="arrow">→</span><div class="node"><code>s</code><small>kill to ring</small></div><span class="arrow">→</span><div class="node"><code>p</code><small>yank</small></div><span class="arrow">→</span><div class="node"><code>S</code><small>delete, ring untouched</small></div></div><p class="flow-caption">Undo is u (Meow) or C-/. Redo is SPC g _. SPC x SPC u opens the undo tree.</p></div>

## Pick between

| Need | Use | Kill ring |
| --- | --- | --- |
| Kill selection | `s` | Saved |
| Delete selection for good | `S` in Meow | Untouched |
| Copy selection, keep text | `y` | Saved |
| Yank last kill | `p` | — |
| Undo / redo | `u` / <code>SPC g _</code> | — |
| Visual undo tree | <code>SPC x SPC u</code> | — |
| Comment line | <code>SPC x ;</code> | — |
| Comment dwim | <code>SPC m ;</code> | — |
| Indent region | <code>SPC x SPC TAB</code> | — |

## How to

1. Select a word: `w`. Kill it: `s`. Paste it later: `p`.
2. Select text and delete without touching clipboard: `S`.
3. Comment a line: <code>SPC x ;</code>.
4. Undo a mistake: `u`. Redo: <code>SPC g _</code>.
5. Try <code>SPC x SPC u</code> when you want to see the undo history.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC m w</code> | Write copy | <span class="emacs-key"><code>M-w</code></span> | `easy-kill` · Current buffer |
| <code>SPC g _</code> | Redo again | <span class="emacs-key"><code>C-M-_</code></span> | `undo-redo` · Current buffer |
| <code>C-?</code> | Redo? | <span class="emacs-key"><code>C-?</code></span> | `undo-redo` · Current buffer |
| <code>SPC x SPC u</code> | X-Undo tree | <span class="emacs-key"><code>C-x u</code></span> | `vundo` · vundo buffer |
| <code>SPC x ;</code> | X-Comment line | <span class="emacs-key"><code>C-x C-;</code></span> | `comment-line` · Current buffer |
| <code>SPC m ;</code> | Comment dwim | <span class="emacs-key"><code>M-;</code></span> | `comment-dwim` · Current buffer |
| <code>SPC x SPC TAB</code> | X-Indent block | <span class="emacs-key"><code>C-x TAB</code></span> | `indent-rigidly` · Current buffer |
| <code>SPC x SPC h</code> | X-Highlight all | <span class="emacs-key"><code>C-x h</code></span> | `mark-whole-buffer` · Current buffer |
| <code>SPC x SPC SPC</code> | X-Rectangle | <span class="emacs-key"><code>C-x SPC</code></span> | `rectangle-mark-mode` · Current buffer |
| <code>SPC x x</code> | X-eXchange point | <span class="emacs-key"><code>C-x C-x</code></span> | `exchange-point-and-mark` · Current buffer |
| <code>C-t</code> | Transpose chars | <span class="emacs-key"><code>C-t</code></span> | `transpose-chars` · Current buffer |
| <code>SPC x o</code> | X-Delete blank lines | <span class="emacs-key"><code>C-x C-o</code></span> | `delete-blank-lines` · Current buffer |
| <code>SPC m &#92;</code> | Delete side spaces | <span class="emacs-key"><code>M-&#92;</code></span> | `delete-horizontal-space` · Current buffer |
| <code>SPC m ^</code> | Join with previous | <span class="emacs-key"><code>M-^</code></span> | `delete-indentation` · Current buffer |
| <code>SPC x l</code> | X-lowercase | <span class="emacs-key"><code>C-x C-l</code></span> | `downcase-region` · Current buffer |
| <code>SPC x u</code> | X-Uppercase | <span class="emacs-key"><code>C-x C-u</code></span> | `upcase-region` · Current buffer |
| <code>SPC x t</code> | X-Transpose lines | <span class="emacs-key"><code>C-x C-t</code></span> | `transpose-lines` · Current buffer |
