# Editing

Meow is selection first: select text, then run a command. Killing copies to the kill ring. Deleting with `S` leaves the kill ring alone.

<div class="diagram"><p class="diagram-title">Selection operators</p><div class="flow"><div class="node accent"><code>Selection</code><small>w, x, motion</small></div><span class="arrow">→</span><div class="node"><code>s</code><small>kill to ring</small></div><span class="arrow">→</span><div class="node"><code>p</code><small>yank</small></div><span class="arrow">→</span><div class="node"><code>S</code><small>delete, ring untouched</small></div></div><p class="flow-caption">Undo is u (Meow) or C-/. Redo is C-M-_. C-x u opens the undo tree.</p></div>

## Pick between

| Need | Use | Kill ring |
| --- | --- | --- |
| Kill selection | `s` in Meow, or `C-w` | Saved |
| Delete selection for good | `S` in Meow | Untouched |
| Copy selection, keep text | `y` in Meow, or `M-w` | Saved |
| Yank last kill | `p` in Meow, or `C-y` | — |
| Undo / redo | `u` or `C-/` / `C-M-_` | — |
| Visual undo tree | `C-x u` | — |
| Comment line | `C-x C-;` | — |
| Comment dwim | `M-;` | — |
| Indent region | `C-x TAB` | — |

## How to

1. Select a word: `w`. Kill it: `s`. Paste it later: `p`.
2. Select text and delete without touching clipboard: `S`.
3. Comment a line: `C-x C-;`.
4. Undo a mistake: `u`. Redo: `C-M-_`.
5. Try `C-x u` when you want to see the undo history.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `M-w` | `easy-kill` | Current buffer |
| `C-M-_` | `undo-redo` | Current buffer |
| `C-?` | `undo-redo` | Current buffer |
| `C-x u` | `vundo` | vundo buffer |
| `C-x C-;` | `comment-line` | Current buffer |
| `M-;` | `comment-dwim` | Current buffer |
| `C-x TAB` | `indent-rigidly` | Current buffer |
| `C-x h` | `mark-whole-buffer` | Current buffer |
| `C-x SPC` | `rectangle-mark-mode` | Current buffer |
| `C-x C-x` | `exchange-point-and-mark` | Current buffer |
| `C-t` | `transpose-chars` | Current buffer |
| `C-x C-o` | `delete-blank-lines` | Current buffer |
| <code>M-&#92;</code> | `delete-horizontal-space` | Current buffer |
| `M-^` | `delete-indentation` | Current buffer |
| `C-x C-l` | `downcase-region` | Current buffer |
| `C-x C-u` | `upcase-region` | Current buffer |
| `C-x C-t` | `transpose-lines` | Current buffer |
