# Centaur Emacs keymap cheat sheet

Modal editing is **Meow**. `SPC` is Meow's keypad.

## States

| State | How you get there | Notes |
| --- | --- | --- |
| normal | default in editing buffers | selection-first editing |
| insert | `i`, `a`, `I`, `A` | plain Emacs typing and keys |
| motion | automatically in Magit, Dired, help, other special buffers | `j`/`k`, `SPC`, native single letters |
| keypad | `SPC` from normal/motion | Emacs Ctrl chords without modifiers |
| beacon | via `meow-beacon` commands | multi-cursor |

`ESC` leaves insert; in normal it cancels the selection.

## Normal state (QWERTY)

| Key | Command | Meaning |
| --- | --- | --- |
| `j` / `k` | `meow-next` / `meow-prev` | down / up |
| `h` / `l` | `meow-left` / `meow-right` | left / right |
| `w` / `W` | `meow-mark-word` / `meow-mark-symbol` | select word / symbol |
| `e` / `E` | `meow-next-word` / `meow-next-symbol` | forward word / symbol |
| `b` / `B` | `meow-back-word` / `meow-back-symbol` | backward word / symbol |
| `x` | `meow-line` | select line(s) |
| `v` | `meow-visit` | jump to match (avy-style) |
| `n` | `meow-search` | search |
| `f` / `t` | `meow-find` / `meow-till` | find / till char |
| `s` | `meow-kill` | kill selection |
| `d` / `D` | `meow-delete` / `meow-backward-delete` | delete / backward delete |
| `c` | `meow-change` | change selection |
| `y` / `p` | `meow-save` / `meow-yank` | copy / paste |
| `r` | `meow-replace` | replace selection |
| `m` | `meow-join` | join lines |
| `u` / `U` | `meow-undo` / `meow-undo-in-selection` | undo |
| `g` | `meow-cancel-selection` | drop selection |
| `,` / `.` | inner / bounds of thing | select inside or around |
| `[` / `]` | beginning / end of thing | |
| `;` | `meow-reverse` | reverse selection |
| `'` | `repeat` | repeat last command |
| `o` / `O` | block / to-block | bracket block |
| `G` / `R` / `Y` | grab / swap-grab / sync-grab | selection registers |
| `z` | `meow-pop-selection` | pop selection history |
| `Q` / `X` | `meow-goto-line` | goto line |
| `=` | `+my/toggle-bool-or-inc` | toggle boolean / increment |
| `+` | `+my/toggle-bool-or-dec` | toggle boolean / decrement |

## Insert state

Plain Emacs. No Evil Ctrl chords anymore; `ESC` returns to normal.

| Key | Command |
| --- | --- |
| `ESC` | `meow-insert-exit` |
| `C-s` | `save-buffer` |

## Space = Meow keypad

`SPC` translates plain keys into Ctrl chords, in normal and motion states.

| Typed | Becomes | Example |
| --- | --- | --- |
| `SPC x f` | `C-x C-f` | find-file |
| `SPC x s` | `C-x C-s` | save-buffer |
| `SPC x 4 f` | `C-x 4 f` | find-file-other-window |
| `SPC x SPC b` | `C-x b` | switch buffer (literal `SPC`) |
| `SPC x SPC p` | `C-x p` | project map |
| `SPC h k` | `C-h k` | describe key |
| `SPC c c` | `C-c C-c` | mode's `C-c` command |
| `SPC 2` | digit argument | prefix argument |
| `SPC /` | `meow-keypad-describe-key` | describe chord |
| `SPC ?` | `meow-cheatsheet` | Meow cheatsheet |

Rules:

- First key `x` / `h` / `c` selects `C-x` / `C-h` / `C-c`; any other first key
  dispatches through the `C-c` leader map.
- Keys after the prefix get Ctrl.
- `SPC` inside keypad toggles literal mode for the rest of the sequence.
- If the Ctrl chord is undefined, the unmodified key is used (fallback).
- `ESC` / `C-g` aborts; `DEL` undoes one translated key.

## Flat keys

| Key | Command | Notes |
| --- | --- | --- |
| `C-s` | `save-buffer` | works in normal and insert |
| `C-c q` | `vr/query-replace` | visual regexp replace |
| `M-e` | `+corfu-popupinfo-echo` | Corfu candidate docs |
| `C-c C-g` | `magit-gptcommit-commit-accept` | Accept AI commit in commit buffer |

## Special buffers

Magit, Dired, help and similar modes start in Meow's **motion** state:
`j`/`k` move, `SPC` opens keypad, and every native single-letter key still
works (`s` stage, `u` unstage in Magit; `D`, `R`, `m` in Dired).

## AI prefix (`C-c A`)

| Key | Command |
| --- | --- |
| `C-c A a` | `agent-shell` |
| `C-c A A` | `agent-shell-dashboard` |
| `C-c A e` | `ellama-chat` |
| `C-c A m` | `ellama-select-model` |
| `C-c A i` | `ellama-code-improve` |
| `C-c A s` | `ellama-summarize` |
| `C-c A k` | `ellama-ask-about` |
| `C-c A t` | `tabby-menu` |
| `C-c A g` | `magit-gptcommit-generate` |

Centaur itself keeps its vanilla keys and hydras (`C-c w`, `C-c m`, `C-c z`);
it also binds `C-c a` to `gptel`.
