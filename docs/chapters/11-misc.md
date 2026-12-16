# Shell, eval, misc

Escape hatches when a key is forgotten or a command has no shortcut. `M-x` runs any command by name; `M-:` evaluates Lisp; `M-!` runs a shell command.

<div class="diagram"><p class="diagram-title">Escape hatches</p><div class="flow"><div class="node accent"><code>M-x</code><small>any command</small></div><span class="arrow">→</span><div class="node"><code>Prompt</code><small>Vertico</small></div><span class="arrow">→</span><div class="node"><code>Result</code><small>buffer or echo</small></div></div><p class="flow-caption">M-: evaluates an expression. C-x C-e evaluates the sexp before point. M-! runs shell command; M-& runs it async.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Run any command | `M-x` | Name completion |
| Eval expression | `M-:` | Echo result |
| Eval last sexp | `C-x C-e` | In Lisp buffers too |
| Shell command | `M-!` | Shows output |
| Async shell command | `M-&` | Does not block |
| Count words | `M-=` | Region or buffer |
| Spell word | `M-$` | ispell |
| Repeat last command | `C-x z` | Repeats |
| Repeat complex command | `C-x ESC ESC` | Edits last command |
| Text size | `C-x C-+` / `C-x C--` / `C-x C-0` | Scale / reset |

## How to

1. Forgot a key: `M-x` and type the command name.
2. Quick calculation: `M-:`, type Lisp, `RET`.
3. Run shell: `M-!`, type command, `RET`.
4. Repeat a command: `C-x z`.

## Reference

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
