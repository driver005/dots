# Emacs Lisp / prog

Evaluate Lisp by region, defun or sexp; results appear in echo area. Compile bytecode from the buffer or file. Helpful opens docs for the symbol at point.

<div class="diagram"><p class="diagram-title">Lisp edit loop</p><div class="flow"><div class="node accent"><code>C-c C-e</code><small>eval region/buffer</small></div><span class="arrow">→</span><div class="node"><code>Echo</code><small>result</small></div><span class="arrow">→</span><div class="node"><code>C-c C-b</code><small>byte-compile</small></div><span class="arrow">→</span><div class="node"><code>C-c C-d</code><small>helpful at point</small></div></div><p class="flow-caption">M-C-x evals defun. C-x C-e evals the sexp before point. M-: evals an expression in the minibuffer.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Eval region or buffer | `C-c C-e` | Whole buffer if no region |
| Eval defun | `M-C-x` | Safer than whole buffer |
| Eval last sexp | `C-x C-e` | Expression before point |
| Eval expression | `M-:` | Minibuffer |
| Byte-compile buffer / file | `C-c C-b` / `C-c C-f` | Warnings |
| Helpful at point | `C-c C-d` | Docs and source |
| Macro expand | `C-c e` | macrostep |
| Indent sexp | `C-M-q` | prog-indent-sexp |
| Fill defun | `M-q` | prog-fill-reindent-defun |

## How to

1. Change a defun: `M-C-x` evals it immediately.
2. Run a region: select it, `C-c C-e`.
3. Check warnings: `C-c C-b`.
4. Inspect a function: `C-c C-d` with point on it.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-c C-e` | `elisp-eval-region-or-buffer` | Current buffer |
| `C-c C-b` | `elisp-byte-compile-buffer` | Current buffer |
| `C-c C-f` | `elisp-byte-compile-file` | Current buffer |
| `C-c C-d` | `helpful-at-point` | Helpful buffer |
| `M-C-x` | `eval-defun` | Echo area |
| `C-c e` | `macrostep-expand` | Current buffer |
| `M-C-q` | `indent-pp-sexp` | Current buffer |
| `M-q` | `prog-fill-reindent-defun` | Current buffer |
