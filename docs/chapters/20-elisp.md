# Emacs Lisp / prog

Evaluate, compile, inspect Lisp.

| Want | Use |
| --- | --- |
| Eval region / buffer | `C-c C-e` |
| Eval defun | `M-C-x` |
| Eval last sexp | `C-x C-e` |
| Compile buffer / file | `C-c C-b` / `C-c C-f` |
| Helpful at point | `C-c C-d` |
| Macro expand | `C-c e` |
| Indent sexp | `C-M-q` |
| Fill defun | `M-q` |

## Keys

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
