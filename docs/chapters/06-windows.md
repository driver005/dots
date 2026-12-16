# Windows and frames

A window shows a buffer inside the current frame. A frame is an OS window. Splitting shows more buffers at once; `C-x 1` cleans up.

<div class="diagram"><p class="diagram-title">Split directions</p><div class="split-grid"><div class="split-card"><p class="split-label"><code>C-x 2</code> split below</p><div class="split-h"><div class="pane">current</div><div class="pane accent">new</div></div></div><div class="split-card"><p class="split-label"><code>C-x 3</code> split right</p><div class="split-v"><div class="pane">current</div><div class="pane accent">new</div></div></div></div><p class="flow-caption">C-x w 2 / C-x w 3 split the frame root. C-x o jumps by label. C-x 1 keeps only this window.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Jump to another window | `C-x o` | ace-window labels; type a label |
| Split current window | `C-x 2` / `C-x 3` | Below / right |
| Split frame root | `C-x w 2` / `C-x w 3` | Ignores side windows |
| Close other windows | `C-x 1` | Keep this one |
| Close this window | `C-x 0` | — |
| Open file in other window | `C-x 4 f` | find-file-other-window |
| Switch buffer in other window | `C-x 4 b` | consult-buffer |
| New / switch frame | `C-x 5 2` / `C-x 5 o` | OS window |
| Tabs | `C-x t 2` / `C-x t o` / `C-x t 0` | New / next / close |
| Balance | `C-x +` | Equal sizes |
| Fit to buffer | `C-x w -` | Shrink window |

## How to

1. Split right: `C-x 3`. Move between panes: `C-x o`, press the label.
2. Open a file in a fresh window: `C-x 4 f`.
3. Clean layout: `C-x 1`.
4. New OS window: `C-x 5 2`.
5. Equalize panes: `C-x +`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-x o` | `ace-window` | Window layout |
| `C-x 0` | `delete-window` | Current buffer |
| `C-x 1` | `delete-other-windows` | Current buffer |
| `C-x 2` | `split-window-below` | Window layout |
| `C-x 3` | `split-window-right` | Window layout |
| `C-x O` | `other-window-backward` | Window layout |
| `C-x w 2` | `split-root-window-below` | Window layout |
| `C-x w 3` | `split-root-window-right` | Window layout |
| `C-x +` | `balance-windows` | Window layout |
| `C-x ^` | `enlarge-window` | Window layout |
| `C-x }` | `enlarge-window-horizontally` | Window layout |
| `C-x {` | `shrink-window-horizontally` | Window layout |
| `C-x -` | `shrink-window-if-larger-than-buffer` | Window layout |
| `C-x w -` | `fit-window-to-buffer` | Window layout |
| `C-x w q` | `quit-window` | Current buffer |
| `C-x 4 f` | `find-file-other-window` | Current buffer |
| `C-x 4 b` | `consult-buffer-other-window` | Vertico |
| `C-x 4 d` | `dired-other-window` | Dired |
| `C-x 5 2` | `make-frame-command` | Frame |
| `C-x 5 o` | `other-frame` | Frame |
| `C-x 5 0` | `delete-frame` | Current buffer |
| `C-x 5 1` | `delete-other-frames` | Current buffer |
| `C-x t 2` | `tab-new` | Current buffer |
| `C-x t o` | `tab-next` | Current buffer |
| `C-x t 0` | `tab-close` | Current buffer |
