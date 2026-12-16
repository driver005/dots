# Search and replace

Find text, then change it.

| Want | Use |
| --- | --- |
| Backward incremental search | `C-r` |
| Forward search with preview | `M-s l` |
| Symbol at point | `M-s .` |
| Match list | `M-s o` |
| Project text | `C-c r` |
| Project regexp | `C-x p g` |
| Simple replace | `M-%` |
| Visual regexp replace | `C-c q` |
| Project replace | `C-x p r` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `C-r` | `isearch-backward` | Current buffer |
| `C-M-s` | `isearch-forward-regexp` | Current buffer |
| `C-M-r` | `isearch-backward-regexp` | Current buffer |
| `M-s l` | `consult-line` | Vertico |
| `M-s .` | `isearch-forward-symbol-at-point` | Current buffer |
| `M-s o` | `occur` | Occur buffer |
| `M-%` | `anzu-query-replace` | Current buffer |
| `C-M-%` | `anzu-query-replace-regexp` | Current buffer |
| `C-c q` | `vr/query-replace` | Current buffer |
| `C-c r` | `consult-ripgrep` | Vertico + rg |
| `C-x p g` | `project-find-regexp` | Vertico |
| `C-x p r` | `project-query-replace-regexp` | Vertico |
