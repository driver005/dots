# Windows and frames

Split, move, resize, close.

| Want | Use |
| --- | --- |
| Jump to window | `C-x o` |
| Split current | `C-x 2` / `C-x 3` |
| Split root | `C-x w 2` / `C-x w 3` |
| Only window | `C-x 1` |
| Open file other window | `C-x 4 f` |
| Balance | `C-x +` |
| New frame | `C-x 5 2` |
| Tabs | `C-x t 2` / `C-x t o` |

## Keys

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
