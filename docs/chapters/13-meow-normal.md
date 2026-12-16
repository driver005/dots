# Meow normal state

Select first, then act. A motion selects; a command applies.

| Want | Use |
| --- | --- |
| Move / select | `h` `j` `k` `l`, words `w` `e`, line `x` |
| Insert text | `i` (type); `ESC` back |
| Insert mode on next line | `A` / `I` |
| Kill selection | `s` |
| Delete selection, keep kill ring | `S` |
| Yank | `p` |
| Copy to kill ring | `y` |
| Cancel selection | `g` |
| Search / visit | `n` / `v` |
| Open keypad | `SPC` |
| Digits expand selection | `0`…`9` |
| Repeat | `'` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `0` | `meow-expand-0` | Selection/state |
| `1` | `meow-expand-1` | Selection/state |
| `2` | `meow-expand-2` | Selection/state |
| `3` | `meow-expand-3` | Selection/state |
| `4` | `meow-expand-4` | Selection/state |
| `5` | `meow-expand-5` | Selection/state |
| `6` | `meow-expand-6` | Selection/state |
| `7` | `meow-expand-7` | Selection/state |
| `8` | `meow-expand-8` | Selection/state |
| `9` | `meow-expand-9` | Selection/state |
| `-` | `negative-argument` | Current buffer |
| `;` | `meow-reverse` | Selection/state |
| `,` | `meow-inner-of-thing` | Selection/state |
| `.` | `meow-bounds-of-thing` | Selection/state |
| `[` | `meow-beginning-of-thing` | Selection/state |
| `]` | `meow-end-of-thing` | Selection/state |
| `a` | `meow-append` | Insert mode |
| `A` | `meow-open-below` | Selection/state |
| `b` | `meow-back-word` | Current buffer |
| `B` | `meow-back-symbol` | Current buffer |
| `c` | `meow-change` | Selection/state |
| `d` | `meow-delete` | Delete text |
| `D` | `meow-backward-delete` | Delete text |
| `e` | `meow-next-word` | Selection/state |
| `E` | `meow-next-symbol` | Selection/state |
| `f` | `meow-find` | Selection/state |
| `g` | `meow-cancel-selection` | Cancel selection |
| `G` | `meow-grab` | Selection/state |
| `h` | `meow-left` | Selection/state |
| `H` | `meow-left-expand` | Selection/state |
| `i` | `meow-insert` | Insert mode |
| `I` | `meow-open-above` | Selection/state |
| `j` | `meow-next` | Selection/state |
| `J` | `meow-next-expand` | Selection/state |
| `k` | `meow-prev` | Selection/state |
| `K` | `meow-prev-expand` | Selection/state |
| `l` | `meow-right` | Selection/state |
| `L` | `meow-right-expand` | Selection/state |
| `m` | `meow-join` | Selection/state |
| `n` | `meow-search` | Selection/state |
| `o` | `meow-block` | Selection/state |
| `O` | `meow-to-block` | Selection/state |
| `p` | `meow-yank` | Insert text |
| `q` | `meow-quit` | Current buffer |
| `Q` | `meow-goto-line` | Selection/state |
| `r` | `meow-replace` | Selection/state |
| `R` | `meow-swap-grab` | Selection/state |
| `s` | `meow-kill` | Kill ring |
| `S` | `+meow-delete-selection` | Current buffer |
| `t` | `meow-till` | Selection/state |
| `u` | `meow-undo` | Undo |
| `U` | `meow-undo-in-selection` | Undo |
| `v` | `meow-visit` | Selection/state |
| `w` | `meow-mark-word` | Selection/state |
| `W` | `meow-mark-symbol` | Selection/state |
| `x` | `meow-line` | Selection/state |
| `X` | `meow-goto-line` | Selection/state |
| `y` | `meow-save` | Kill ring |
| `Y` | `meow-sync-grab` | Selection/state |
| `z` | `meow-pop-selection` | Selection/state |
| `'` | `repeat` | Repeat last command |
| `=` | `+my/toggle-bool-or-inc` | Current buffer |
| `+` | `+my/toggle-bool-or-dec` | Current buffer |
| `SPC` | `meow-keypad` | Keypad |
