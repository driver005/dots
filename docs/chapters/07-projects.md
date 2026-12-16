# Projects and version control

Act on the current project.

| Want | Use |
| --- | --- |
| Project file | `C-x p f` |
| Project regexp | `C-x p g` |
| Switch project | `C-x p p` |
| Compile | `C-x p c` |
| Shell / eshell | `C-x p s` / `C-x p e` |
| Magit status | `C-x g` |
| Magit dispatch | `C-x ESC g` |
| Commit / diff / log | `C-x v v` / `C-x v =` / `C-x v l` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `C-x p f` | `project-find-file` | Vertico |
| `C-x p g` | `project-find-regexp` | Vertico |
| `C-x p r` | `project-query-replace-regexp` | Vertico |
| `C-x p p` | `project-switch-project` | Vertico |
| `C-x p d` | `project-find-dir` | Vertico |
| `C-x p b` | `consult-project-buffer` | Vertico |
| `C-x p c` | `project-compile` | Current buffer |
| `C-x p e` | `project-eshell` | Current buffer |
| `C-x p s` | `project-shell` | Current buffer |
| `C-x p k` | `project-kill-buffers` | Current buffer |
| `C-x p v` | `project-vc-dir` | Current buffer |
| `C-x g` | `magit-status` | Magit |
| `C-x ESC g` | `magit-dispatch` | Magit |
| `C-x v v` | `vc-next-action` | Current buffer |
| `C-x v =` | `vc-diff` | Current buffer |
| `C-x v l` | `vc-print-log` | Current buffer |
| `C-x v u` | `vc-revert` | Current buffer |
| `C-x v d` | `vc-dir` | Current buffer |
| `C-x v g` | `vc-annotate` | Current buffer |
| `C-x v ~` | `vc-revision-other-window` | Current buffer |
