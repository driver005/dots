# Projects and version control

Project commands use the current VCS root. Switch project once, then files, search, compile and shells all start there. Magit owns git work.

<div class="diagram"><p class="diagram-title">Project hub</p><div class="flow"><div class="node accent"><code>C-x p p</code><small>switch project</small></div><span class="arrow">→</span><div class="node"><code>C-x p f / g / r</code><small>file, regexp, replace</small></div><span class="arrow">→</span><div class="node"><code>C-x g</code><small>Magit status</small></div><span class="arrow">→</span><div class="node"><code>C-x v = / l</code><small>VC diff, log</small></div></div><p class="flow-caption">C-x p c compiles. C-x p s / C-x p e open shell / eshell at the root. C-x p k kills project buffers.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Switch project | `C-x p p` | Choose root |
| File in project | `C-x p f` | Only project files |
| Regexp in project | `C-x p g` | All project files |
| Replace in project | `C-x p r` | Query replace regexp |
| Compile | `C-x p c` | Project root |
| Shell / eshell | `C-x p s` / `C-x p e` | Root as cwd |
| Project buffer list | `C-x p b` | Current project |
| Kill project buffers | `C-x p k` | Clean up |
| Git status | `C-x g` | Magit |
| Any Magit action | `C-x ESC g` | Dispatch menu |
| Commit / diff / log | `C-x v v` / `C-x v =` / `C-x v l` | Built-in VC |

## How to

1. Enter a project: `C-x p p`, pick it.
2. Open a project file: `C-x p f`, type name, `RET`.
3. Compile: `C-x p c`.
4. Open Magit: `C-x g`.

## Reference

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
