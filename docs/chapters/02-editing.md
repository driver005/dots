# Editing

Change text in the current buffer.

| Want | Use |
| --- | --- |
| Kill selection | `s` in Meow, or `C-w` |
| Delete selection without kill ring | `S` in Meow |
| Yank | `p` in Meow, or `C-y` |
| Undo / redo | `u`/`C-/`, `C-M-_` |
| Undo tree | `C-x u` |
| Comment line | `C-x C-;` |
| Indent region | `C-x TAB` |
| Rectangle | `C-x SPC` |

## Keys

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
