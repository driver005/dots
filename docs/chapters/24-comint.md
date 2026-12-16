# Comint shells

Shells, REPLs and agent-shell.

| Want | Use |
| --- | --- |
| Send input | `RET` |
| Interrupt subjob | `C-c C-c` |
| Stop / quit subjob | `C-c C-z` / `C-c C-\` |
| Send EOF | `C-c C-d` |
| Kill current input | `C-c C-u` |
| Show output start | `C-c C-r` |
| Delete output | `C-c C-o` |
| Next / previous prompt | `C-c C-n` / `C-c C-p` |
| Input history | `M-n` / `M-p` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `RET` | `comint-send-input` | Comint buffer |
| `C-c C-c` | `comint-interrupt-subjob` | Comint buffer |
| `C-c C-z` | `comint-stop-subjob` | Comint buffer |
| <code>C-c C-&#92;</code> | `comint-quit-subjob` | Comint buffer |
| `C-c C-d` | `comint-send-eof` | Comint buffer |
| `C-c C-u` | `comint-kill-input` | Comint buffer |
| `C-c C-r` | `comint-show-output` | Comint buffer |
| `C-c C-e` | `comint-show-maximum-output` | Comint buffer |
| `C-c C-o` | `comint-delete-output` | Comint buffer |
| `C-c C-p` | `comint-previous-prompt` | Comint buffer |
| `C-c C-n` | `comint-next-prompt` | Comint buffer |
| `M-p` | `comint-previous-input` | Comint buffer |
| `M-n` | `comint-next-input` | Comint buffer |
| `C-c .` | `comint-insert-previous-argument` | Comint buffer |
| `C-c C-l` | `comint-dynamic-list-input-ring` | Comint buffer |
