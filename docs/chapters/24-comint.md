# Comint shells

Comint runs interactive processes: shells, REPLs, agent-shell. `RET` sends input. Use `C-c C-c` to interrupt, `C-c C-z` to stop, `C-c C-o` to clear output. `M-p` recalls earlier input.

<div class="diagram"><p class="diagram-title">Interactive process</p><div class="flow"><div class="node accent"><code>C-c p s</code><small>project shell</small></div><span class="arrow">→</span><div class="node"><code>Type + RET</code><small>send input</small></div><span class="arrow">→</span><div class="node"><code>Output</code><small>buffer</small></div><span class="arrow">→</span><div class="node"><code>C-c C-c</code><small>interrupt</small></div><span class="arrow">→</span><div class="node"><code>M-p</code><small>recall input</small></div></div><p class="flow-caption">C-c C-u kills current input. C-c C-r jumps to output start. C-c C-n / C-c C-p move between prompts.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Send input | `RET` | — |
| Interrupt subjob | `C-c C-c` | Ctrl-C |
| Stop subjob | `C-c C-z` | Suspend |
| Quit subjob | <code>C-c C-&#92;</code> | Stronger |
| Send EOF | `C-c C-d` | End input |
| Kill current input | `C-c C-u` | Clear line |
| Show output start | `C-c C-r` | — |
| Delete output | `C-c C-o` | Clean buffer |
| Next / previous prompt | `C-c C-n` / `C-c C-p` | Jump |
| Input history | `M-n` / `M-p` | Previous commands |
| Insert previous argument | `C-c .` | — |

## How to

1. Open a project shell: `C-x p s` (or `C-x p e` for eshell).
2. Run a command: type, `RET`.
3. Long output: `C-c C-o` clears it; `C-c C-r` jumps to start.
4. Stuck process: `C-c C-c` interrupts, `C-c C-z` stops.

## Reference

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
