# Files and buffers

Vertico is a prompt: type or filter, pick one thing, done. Dired is a folder view: see files and act on many. Same file, two tools.

<div class="diagram"><p class="diagram-title">File entry points</p><div class="flow"><div class="node accent"><code>SPC x f</code><small>Vertico prompt</small></div><span class="arrow">→</span><div class="node"><code>File buffer</code><small>editing</small></div><span class="arrow">→</span><div class="node"><code>SPC x j</code><small>Dired at this file</small></div></div><p class="flow-caption">C-j on a folder in the prompt accepts it, then find-file opens Dired. SPC x SPC d opens Dired directly.</p></div>

## Pick between

| If you have | Use | Result |
| --- | --- | --- |
| Full or partial path | <code>SPC x f</code> | Vertico prompt |
| Current project | <code>SPC x SPC p SPC f</code> | Project file prompt |
| Recently opened | <code>SPC x r</code> | Recent files |
| Already open | <code>SPC x SPC b</code> | Buffer switch |
| A folder to inspect | <code>SPC x SPC d</code> or <code>SPC x j</code> | Dired |
| Several buffers to save | <code>SPC x SPC s</code> | Save prompts |
| Done with Emacs | <code>SPC x c</code> | Quit |

## How to

1. Open a file: <code>SPC x f</code>, type a few letters, `RET`.
2. Save: <code>SPC x s</code>. Save as: <code>SPC x w</code>.
3. Jump to this file's folder: <code>SPC x j</code>.
4. Switch back to another buffer: <code>SPC x SPC b</code>.
5. Kill a buffer: <code>SPC x SPC k</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC x f</code> | X-Files: open file | <span class="emacs-key"><code>C-x C-f</code></span> | `find-file` · Vertico |
| <code>SPC x s</code> | X-Save | <span class="emacs-key"><code>C-x C-s</code></span> | `save-buffer` · Save |
| <code>SPC x w</code> | X-Write: save as | <span class="emacs-key"><code>C-x C-w</code></span> | `write-file` · Vertico |
| <code>SPC x SPC s</code> | Save several | <span class="emacs-key"><code>C-x s</code></span> | `save-some-buffers` · Save prompts |
| <code>SPC x c</code> | X-Close Emacs | <span class="emacs-key"><code>C-x C-c</code></span> | `save-buffers-kill-terminal` · Save + quit |
| <code>SPC x SPC b</code> | X-Buffer switch | <span class="emacs-key"><code>C-x b</code></span> | `consult-buffer` · Vertico |
| <code>SPC x b</code> | X-Buffer list | <span class="emacs-key"><code>C-x C-b</code></span> | `ibuffer` · Ibuffer buffer |
| <code>SPC x SPC k</code> | X-Kill buffer | <span class="emacs-key"><code>C-x k</code></span> | `kill-buffer` · Current buffer |
| <code>SPC x r</code> | X-Recent | <span class="emacs-key"><code>C-x C-r</code></span> | `consult-recent-file` · Vertico |
| <code>SPC x v</code> | X-Visit alternate | <span class="emacs-key"><code>C-x C-v</code></span> | `find-alternate-file` · Vertico |
| <code>SPC x d</code> | X-Dir pick | <span class="emacs-key"><code>C-x C-d</code></span> | `consult-dir` · Vertico |
| <code>SPC x SPC i</code> | X-Insert file | <span class="emacs-key"><code>C-x i</code></span> | `insert-file` · Vertico |
| <code>SPC x SPC d</code> | X-Dired | <span class="emacs-key"><code>C-x d</code></span> | `dired` · Dired |
| <code>SPC x j</code> | X-Jump to folder | <span class="emacs-key"><code>C-x C-j</code></span> | `dired-jump` · Dired |
| <code>SPC x q</code> | X-Read-only | <span class="emacs-key"><code>C-x C-q</code></span> | `read-only-mode` · Current buffer |
| <code>SPC x SPC #</code> | X-Server done | <span class="emacs-key"><code>C-x #</code></span> | `server-edit` · Current buffer |
