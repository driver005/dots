# Emacs keys on the go

Mobile book for this Centaur + Meow config. Terse on purpose. Full dump lives in `KEYMAP.global.md`.

## Pick the right tool

| You need | Use | Why |
| --- | --- | --- |
| File by path | `C-x C-f` | Vertico prompt |
| File in project | `C-x p f` | Project root |
| Recent file | `C-x C-r` | File history |
| Open buffer | `C-x b` | Buffer list |
| Folder view | `C-x d` or `C-x C-j` | Dired |
| Text anywhere in project | `C-c r` | Ripgrep |
| Symbol in current file | `M-g i` | Imenu |
| Definition | `M-g .` | xref |
| References | `M-?` | xref |
| Back after jump | `M-,` | xref history |

## When in a prompt

| Key | Use |
| --- | --- |
| `RET` | Enter folder or accept file |
| `C-j` | Accept candidate; folder opens Dired instead |
| `TAB` | Insert candidate into prompt |
| `M-RET` | Accept typed text, not candidate |
| `M-n` / `M-p` | Earlier / later prompt |
| `M-r` | Search prompt history |
| `C-g` | Cancel |

## How to press keys

| Form | Meaning |
| --- | --- |
| `C-x C-f` | Hold Ctrl, press x, then f |
| `SPC x f` | Keypad: `SPC`, `x` = `C-x`, `f` = `C-f` |
| `SPC x SPC b` | Literal space: `C-x b` |
| `SPC f` | Keypad leader is `C-c`: `C-c f` |
| `M-g .` | Alt+g then `.` |

## Meow states

| State | Use for |
| --- | --- |
| Normal | Select, edit, run commands |
| Motion | Move without selecting; Dired and read-only buffers |
| Insert | Type text; `ESC` returns to normal |
| Keypad | Reach `C-x`, `C-c`, `C-h`, `M-` without modifiers |

## Two rules

| Rule | Details |
| --- | --- |
| Know the path | Vertico. Pick fast. |
| Acting on files | Dired. List, mark, batch. |
| Know the text | Ripgrep or `M-s l`. |
| Know the symbol | `M-g i`, `M-g .`, `M-?`. |
