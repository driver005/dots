# Emacs Lisp / prog

Evaluate Lisp by region, defun or sexp; results appear in echo area. Compile bytecode from the buffer or file. Helpful opens docs for the symbol at point.

<div class="diagram"><p class="diagram-title">Lisp edit loop</p><div class="flow"><div class="node accent"><code>SPC c e</code><small>eval region/buffer</small></div><span class="arrow">→</span><div class="node"><code>Echo</code><small>result</small></div><span class="arrow">→</span><div class="node"><code>SPC c b</code><small>byte-compile</small></div><span class="arrow">→</span><div class="node"><code>SPC c d</code><small>helpful at point</small></div></div><p class="flow-caption">SPC g x evals defun. SPC x e evals the sexp before point. SPC m : evals an expression in the minibuffer.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Eval region or buffer | <code>SPC c e</code> | Whole buffer if no region |
| Eval defun | <code>SPC g x</code> | Safer than whole buffer |
| Eval last sexp | <code>SPC x e</code> | Expression before point |
| Eval expression | <code>SPC m :</code> | Minibuffer |
| Byte-compile buffer / file | <code>SPC c b</code> / <code>SPC c f</code> | Warnings |
| Helpful at point | <code>SPC c d</code> | Docs and source |
| Macro expand | <code>SPC c SPC e</code> | macrostep |
| Indent sexp | <code>SPC g q</code> | prog-indent-sexp |
| Fill defun | <code>SPC m q</code> | prog-fill-reindent-defun |

## How to

1. Change a defun: <code>SPC g x</code> evals it immediately.
2. Run a region: select it, <code>SPC c e</code>.
3. Check warnings: <code>SPC c b</code>.
4. Inspect a function: <code>SPC c d</code> with point on it.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC c e</code> | Elisp eval region or buffer | <span class="emacs-key"><code>C-c C-e</code></span> | `elisp-eval-region-or-buffer` · Current buffer |
| <code>SPC c b</code> | Elisp byte compile buffer | <span class="emacs-key"><code>C-c C-b</code></span> | `elisp-byte-compile-buffer` · Current buffer |
| <code>SPC c f</code> | Elisp byte compile file | <span class="emacs-key"><code>C-c C-f</code></span> | `elisp-byte-compile-file` · Current buffer |
| <code>SPC c d</code> | Helpful at point | <span class="emacs-key"><code>C-c C-d</code></span> | `helpful-at-point` · Helpful buffer |
| <code>SPC g x</code> | Eval defun | <span class="emacs-key"><code>M-C-x</code></span> | `eval-defun` · Echo area |
| <code>SPC c SPC e</code> | Macrostep expand | <span class="emacs-key"><code>C-c e</code></span> | `macrostep-expand` · Current buffer |
| <code>SPC g q</code> | Indent pp sexp | <span class="emacs-key"><code>M-C-q</code></span> | `indent-pp-sexp` · Current buffer |
| <code>SPC m q</code> | Prog fill reindent defun | <span class="emacs-key"><code>M-q</code></span> | `prog-fill-reindent-defun` · Current buffer |
