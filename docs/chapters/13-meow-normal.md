# Meow normal state

Normal is the control state. Motion selects first; command acts on that selection. There is no visual mode. `i` enters insert, `ESC` returns, `SPC` opens keypad.

<div class="diagram"><p class="diagram-title">Selection first</p><div class="flow"><div class="node accent"><code>Motion</code><small>h j k l, w, x</small></div><span class="arrow">→</span><div class="node"><code>Selection</code><small>active region</small></div><span class="arrow">→</span><div class="node"><code>Operator</code><small>s, S, c, r, y, p</small></div></div><p class="flow-caption">Normal --i--> Insert --ESC--> Normal. Normal --SPC--> Keypad --ESC--> Normal. Digits 0-9 extend selection by N units.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Select word / symbol / line | `w` / `W` / `x` | Then operator |
| Move | `h` `j` `k` `l` | Selects in normal |
| Insert text | `i` | `ESC` back to normal |
| Append after cursor | `a` | — |
| Open line below / above | `A` / `I` | Opens in insert |
| Kill selection | `s` | Kill ring |
| Delete selection no kill ring | `S` | Keeps clipboard |
| Copy selection to kill ring | `y` | — |
| Yank | `p` | Paste |
| Replace selection with clipboard | `r` | — |
| Undo | `u` | `U` undo in selection |
| Cancel selection | `g` | — |
| Search / visit | `n` / `v` | — |
| Open keypad | `SPC` | No modifiers |
| Repeat | `'` | Repeat last command |

## How to

1. Select a word: `w`; kill: `s`; paste: `p`.
2. Insert text: `i`, type, `ESC`.
3. Delete without clipboard: select, `S`.
4. Cancel a selection and start over: `g`.
5. Type a chord without Ctrl: `SPC` then keypad keys.

## Reference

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
