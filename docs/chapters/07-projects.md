# Projects and version control

Project commands use the current VCS root. Switch project once, then files, search, compile and shells all start there. Magit owns git work.

<div class="diagram"><p class="diagram-title">Project hub</p><div class="flow"><div class="node accent"><code>SPC x SPC p SPC p</code><small>switch project</small></div><span class="arrow">→</span><div class="node"><code>SPC x SPC p SPC f / SPC x SPC p SPC g / SPC x SPC p SPC r</code><small>file, regexp, replace</small></div><span class="arrow">→</span><div class="node"><code>SPC x SPC g</code><small>Magit status</small></div><span class="arrow">→</span><div class="node"><code>SPC x SPC v SPC = / SPC x SPC v SPC l</code><small>VC diff, log</small></div></div><p class="flow-caption">SPC x SPC p SPC c compiles. SPC x SPC p SPC s / SPC x SPC p SPC e open shell / eshell at the root. SPC x SPC p SPC k kills project buffers.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Switch project | <code>SPC x SPC p SPC p</code> | Choose root |
| File in project | <code>SPC x SPC p SPC f</code> | Only project files |
| Regexp in project | <code>SPC x SPC p SPC g</code> | All project files |
| Replace in project | <code>SPC x SPC p SPC r</code> | Query replace regexp |
| Compile | <code>SPC x SPC p SPC c</code> | Project root |
| Shell / eshell | <code>SPC x SPC p SPC s</code> / <code>SPC x SPC p SPC e</code> | Root as cwd |
| Project buffer list | <code>SPC x SPC p SPC b</code> | Current project |
| Kill project buffers | <code>SPC x SPC p SPC k</code> | Clean up |
| Git status | <code>SPC x SPC g</code> | Magit |
| Any Magit action | <code>SPC x SPC ESC SPC g</code> | Dispatch menu |
| Commit / diff / log | <code>SPC x SPC v SPC v</code> / <code>SPC x SPC v SPC =</code> / <code>SPC x SPC v SPC l</code> | Built-in VC |

## How to

1. Enter a project: <code>SPC x SPC p SPC p</code>, pick it.
2. Open a project file: <code>SPC x SPC p SPC f</code>, type name, `RET`.
3. Compile: <code>SPC x SPC p SPC c</code>.
4. Open Magit: <code>SPC x SPC g</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC x SPC p SPC f</code> | Project file | <span class="emacs-key"><code>C-x p f</code></span> | `project-find-file` · Vertico |
| <code>SPC x SPC p SPC g</code> | Project grep | <span class="emacs-key"><code>C-x p g</code></span> | `project-find-regexp` · Vertico |
| <code>SPC x SPC p SPC r</code> | Project replace | <span class="emacs-key"><code>C-x p r</code></span> | `project-query-replace-regexp` · Vertico |
| <code>SPC x SPC p SPC p</code> | Project pick | <span class="emacs-key"><code>C-x p p</code></span> | `project-switch-project` · Vertico |
| <code>SPC x SPC p SPC d</code> | Project dir | <span class="emacs-key"><code>C-x p d</code></span> | `project-find-dir` · Vertico |
| <code>SPC x SPC p SPC b</code> | Project buffer | <span class="emacs-key"><code>C-x p b</code></span> | `consult-project-buffer` · Vertico |
| <code>SPC x SPC p SPC c</code> | Project compile | <span class="emacs-key"><code>C-x p c</code></span> | `project-compile` · Current buffer |
| <code>SPC x SPC p SPC e</code> | Project eshell | <span class="emacs-key"><code>C-x p e</code></span> | `project-eshell` · Current buffer |
| <code>SPC x SPC p SPC s</code> | Project shell | <span class="emacs-key"><code>C-x p s</code></span> | `project-shell` · Current buffer |
| <code>SPC x SPC p SPC k</code> | Project kill buffers | <span class="emacs-key"><code>C-x p k</code></span> | `project-kill-buffers` · Current buffer |
| <code>SPC x SPC p SPC v</code> | Project vc dir | <span class="emacs-key"><code>C-x p v</code></span> | `project-vc-dir` · Current buffer |
| <code>SPC x SPC g</code> | Git Magit status | <span class="emacs-key"><code>C-x g</code></span> | `magit-status` · Magit |
| <code>SPC x SPC ESC SPC g</code> | Git dispatch | <span class="emacs-key"><code>C-x ESC g</code></span> | `magit-dispatch` · Magit |
| <code>SPC x SPC v SPC v</code> | Version commit | <span class="emacs-key"><code>C-x v v</code></span> | `vc-next-action` · Current buffer |
| <code>SPC x SPC v SPC =</code> | Version diff | <span class="emacs-key"><code>C-x v =</code></span> | `vc-diff` · Current buffer |
| <code>SPC x SPC v SPC l</code> | Version log | <span class="emacs-key"><code>C-x v l</code></span> | `vc-print-log` · Current buffer |
| <code>SPC x SPC v SPC u</code> | Version revert | <span class="emacs-key"><code>C-x v u</code></span> | `vc-revert` · Current buffer |
| <code>SPC x SPC v SPC d</code> | Version dir | <span class="emacs-key"><code>C-x v d</code></span> | `vc-dir` · Current buffer |
| <code>SPC x SPC v SPC g</code> | Version annotate | <span class="emacs-key"><code>C-x v g</code></span> | `vc-annotate` · Current buffer |
| <code>SPC x SPC v SPC ~</code> | Version rev | <span class="emacs-key"><code>C-x v ~</code></span> | `vc-revision-other-window` · Current buffer |
