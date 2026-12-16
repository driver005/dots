# Shell, eval, misc

Escape hatch keys.

| Want | Use |
| --- | --- |
| Any command | `M-x` |
| Eval expression | `M-:` |
| Eval last sexp | `C-x C-e` |
| Shell command | `M-!` |
| Async shell | `M-&` |
| Count words | `M-=` |
| Spell word | `M-$` |
| Repeat command | `C-x z` |
| Text size | `C-x C-+` / `C-x C--` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `M-x` | `execute-extended-command` | Vertico |
| `M-:` | `eval-expression` | Echo area |
| `C-x C-e` | `eval-last-sexp` | Echo area |
| `M-!` | `shell-command` | Shell output buffer |
| `M-&` | `async-shell-command` | Shell output buffer |
| `M-=` | `count-words-region` | Current buffer |
| `M-$` | `ispell-word` | Current buffer |
| `C-x ESC ESC` | `repeat-complex-command` | Current buffer |
| `C-x z` | `repeat` | Repeat last command |
| `C-x =` | `what-cursor-position` | Current buffer |
| `C-x *` | `calc-dispatch` | Current buffer |
| `C-x C-z` | `suspend-frame` | Current buffer |
| `C-x f` | `set-fill-column` | Current buffer |
| `C-x ;` | `comment-set-column` | Current buffer |
| `C-x C-0` | `text-scale-adjust` | Current buffer |
| `C-x C-+` | `text-scale-adjust` | Current buffer |
| `C-x C--` | `text-scale-adjust` | Current buffer |
