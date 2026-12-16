# Shell, eval, misc

Escape hatches when a key is forgotten or a command has no shortcut. <code>SPC m x</code> runs any command by name; <code>SPC m :</code> evaluates Lisp; <code>SPC m !</code> runs a shell command.

<div class="diagram"><p class="diagram-title">Escape hatches</p><div class="flow"><div class="node accent"><code>SPC m x</code><small>any command</small></div><span class="arrow">→</span><div class="node"><code>Prompt</code><small>Vertico</small></div><span class="arrow">→</span><div class="node"><code>Result</code><small>buffer or echo</small></div></div><p class="flow-caption">SPC m : evaluates an expression. SPC x e evaluates the sexp before point. SPC m ! runs shell command; SPC m & runs it async.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Run any command | <code>SPC m x</code> | Name completion |
| Eval expression | <code>SPC m :</code> | Echo result |
| Eval last sexp | <code>SPC x e</code> | In Lisp buffers too |
| Shell command | <code>SPC m !</code> | Shows output |
| Async shell command | <code>SPC m &amp;</code> | Does not block |
| Count words | <code>SPC m =</code> | Region or buffer |
| Spell word | <code>SPC m $</code> | ispell |
| Repeat last command | <code>SPC x SPC z</code> | Repeats |
| Repeat complex command | <code>SPC x SPC ESC SPC ESC</code> | Edits last command |
| Text size | <code>SPC x +</code> / <code>SPC x -</code> / <code>SPC x 0</code> | Scale / reset |

## How to

1. Forgot a key: <code>SPC m x</code> and type the command name.
2. Quick calculation: <code>SPC m :</code>, type Lisp, `RET`.
3. Run shell: <code>SPC m !</code>, type command, `RET`.
4. Repeat a command: <code>SPC x SPC z</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC m x</code> | Execute command | <span class="emacs-key"><code>M-x</code></span> | `execute-extended-command` · Vertico |
| <code>SPC m :</code> | Evaluate expression | <span class="emacs-key"><code>M-:</code></span> | `eval-expression` · Echo area |
| <code>SPC x e</code> | Eval last sexp | <span class="emacs-key"><code>C-x C-e</code></span> | `eval-last-sexp` · Echo area |
| <code>SPC m !</code> | Shell command | <span class="emacs-key"><code>M-!</code></span> | `shell-command` · Shell output buffer |
| <code>SPC m &amp;</code> | Async shell | <span class="emacs-key"><code>M-&amp;</code></span> | `async-shell-command` · Shell output buffer |
| <code>SPC m =</code> | Count words | <span class="emacs-key"><code>M-=</code></span> | `count-words-region` · Current buffer |
| <code>SPC m $</code> | Spell word | <span class="emacs-key"><code>M-$</code></span> | `ispell-word` · Current buffer |
| <code>SPC x SPC ESC SPC ESC</code> | Repeat complex | <span class="emacs-key"><code>C-x ESC ESC</code></span> | `repeat-complex-command` · Current buffer |
| <code>SPC x SPC z</code> | Repeat last | <span class="emacs-key"><code>C-x z</code></span> | `repeat` · Repeat last command |
| <code>SPC x SPC =</code> | Cursor info | <span class="emacs-key"><code>C-x =</code></span> | `what-cursor-position` · Current buffer |
| <code>SPC x SPC *</code> | Calculator | <span class="emacs-key"><code>C-x *</code></span> | `calc-dispatch` · Current buffer |
| <code>SPC x z</code> | Suspend frame | <span class="emacs-key"><code>C-x C-z</code></span> | `suspend-frame` · Current buffer |
| <code>SPC x SPC f</code> | Fill column | <span class="emacs-key"><code>C-x f</code></span> | `set-fill-column` · Current buffer |
| <code>SPC x SPC ;</code> | Comment column | <span class="emacs-key"><code>C-x ;</code></span> | `comment-set-column` · Current buffer |
| <code>SPC x 0</code> | Text scale reset | <span class="emacs-key"><code>C-x C-0</code></span> | `text-scale-adjust` · Current buffer |
| <code>SPC x +</code> | Text scale up | <span class="emacs-key"><code>C-x C-+</code></span> | `text-scale-adjust` · Current buffer |
| <code>SPC x -</code> | Text scale down | <span class="emacs-key"><code>C-x C--</code></span> | `text-scale-adjust` · Current buffer |
