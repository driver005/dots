# Files and buffers

Vertico is a prompt: type or filter, pick one thing, done. Dired is a folder view: see files and act on many. Same file, two tools.

<div class="diagram"><p class="diagram-title">File entry points</p><div class="flow"><div class="node accent"><code>C-x C-f</code><small>Vertico prompt</small></div><span class="arrow">→</span><div class="node"><code>File buffer</code><small>editing</small></div><span class="arrow">→</span><div class="node"><code>C-x C-j</code><small>Dired at this file</small></div></div><p class="flow-caption">C-j on a folder in the prompt accepts it, then find-file opens Dired. C-x d opens Dired directly.</p></div>

## Pick between

| If you have | Use | Result |
| --- | --- | --- |
| Full or partial path | `C-x C-f` | Vertico prompt |
| Current project | `C-x p f` | Project file prompt |
| Recently opened | `C-x C-r` | Recent files |
| Already open | `C-x b` | Buffer switch |
| A folder to inspect | `C-x d` or `C-x C-j` | Dired |
| Several buffers to save | `C-x s` | Save prompts |
| Done with Emacs | `C-x C-c` | Quit |

## How to

1. Open a file: `C-x C-f`, type a few letters, `RET`.
2. Save: `C-x C-s`. Save as: `C-x C-w`.
3. Jump to this file's folder: `C-x C-j`.
4. Switch back to another buffer: `C-x b`.
5. Kill a buffer: `C-x k`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-x C-f` | `find-file` | Vertico |
| `C-x C-s` | `save-buffer` | Save |
| `C-x C-w` | `write-file` | Vertico |
| `C-x s` | `save-some-buffers` | Save prompts |
| `C-x C-c` | `save-buffers-kill-terminal` | Save + quit |
| `C-x b` | `consult-buffer` | Vertico |
| `C-x C-b` | `ibuffer` | Ibuffer buffer |
| `C-x k` | `kill-buffer` | Current buffer |
| `C-x C-r` | `consult-recent-file` | Vertico |
| `C-x C-v` | `find-alternate-file` | Vertico |
| `C-x C-d` | `consult-dir` | Vertico |
| `C-x i` | `insert-file` | Vertico |
| `C-x d` | `dired` | Dired |
| `C-x C-j` | `dired-jump` | Dired |
| `C-x C-q` | `read-only-mode` | Current buffer |
| `C-x #` | `server-edit` | Current buffer |
