# Comint shells

Comint runs interactive processes: shells, REPLs, agent-shell. `RET` sends input. Use <code>SPC c c</code> to interrupt, <code>SPC c z</code> to stop, <code>SPC c o</code> to clear output. <code>SPC m p</code> recalls earlier input.

<div class="diagram"><p class="diagram-title">Interactive process</p><div class="flow"><div class="node accent"><code>SPC c SPC p SPC s</code><small>project shell</small></div><span class="arrow">→</span><div class="node"><code>Type + RET</code><small>send input</small></div><span class="arrow">→</span><div class="node"><code>Output</code><small>buffer</small></div><span class="arrow">→</span><div class="node"><code>SPC c c</code><small>interrupt</small></div><span class="arrow">→</span><div class="node"><code>SPC m p</code><small>recall input</small></div></div><p class="flow-caption">SPC c u kills current input. SPC c r jumps to output start. SPC c n / SPC c p move between prompts.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Send input | `RET` | — |
| Interrupt subjob | <code>SPC c c</code> | Ctrl-C |
| Stop subjob | <code>SPC c z</code> | Suspend |
| Quit subjob | <code>SPC c &#92;</code> | Stronger |
| Send EOF | <code>SPC c d</code> | End input |
| Kill current input | <code>SPC c u</code> | Clear line |
| Show output start | <code>SPC c r</code> | — |
| Delete output | <code>SPC c o</code> | Clean buffer |
| Next / previous prompt | <code>SPC c n</code> / <code>SPC c p</code> | Jump |
| Input history | <code>SPC m n</code> / <code>SPC m p</code> | Previous commands |
| Insert previous argument | <code>SPC c SPC .</code> | — |

## How to

1. Open a project shell: <code>SPC x SPC p SPC s</code> (or <code>SPC x SPC p SPC e</code> for eshell).
2. Run a command: type, `RET`.
3. Long output: <code>SPC c o</code> clears it; <code>SPC c r</code> jumps to start.
4. Stuck process: <code>SPC c c</code> interrupts, <code>SPC c z</code> stops.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>RET</code> | Comint send input | <span class="emacs-key"><code>RET</code></span> | `comint-send-input` · Comint buffer |
| <code>SPC c c</code> | Comint interrupt subjob | <span class="emacs-key"><code>C-c C-c</code></span> | `comint-interrupt-subjob` · Comint buffer |
| <code>SPC c z</code> | Comint stop subjob | <span class="emacs-key"><code>C-c C-z</code></span> | `comint-stop-subjob` · Comint buffer |
| <code>SPC c &#92;</code> | Comint quit subjob | <span class="emacs-key"><code>C-c C-&#92;</code></span> | `comint-quit-subjob` · Comint buffer |
| <code>SPC c d</code> | Comint send eof | <span class="emacs-key"><code>C-c C-d</code></span> | `comint-send-eof` · Comint buffer |
| <code>SPC c u</code> | Comint kill input | <span class="emacs-key"><code>C-c C-u</code></span> | `comint-kill-input` · Comint buffer |
| <code>SPC c r</code> | Comint show output | <span class="emacs-key"><code>C-c C-r</code></span> | `comint-show-output` · Comint buffer |
| <code>SPC c e</code> | Comint show maximum output | <span class="emacs-key"><code>C-c C-e</code></span> | `comint-show-maximum-output` · Comint buffer |
| <code>SPC c o</code> | Comint delete output | <span class="emacs-key"><code>C-c C-o</code></span> | `comint-delete-output` · Comint buffer |
| <code>SPC c p</code> | Comint previous prompt | <span class="emacs-key"><code>C-c C-p</code></span> | `comint-previous-prompt` · Comint buffer |
| <code>SPC c n</code> | Comint next prompt | <span class="emacs-key"><code>C-c C-n</code></span> | `comint-next-prompt` · Comint buffer |
| <code>SPC m p</code> | Comint previous input | <span class="emacs-key"><code>M-p</code></span> | `comint-previous-input` · Comint buffer |
| <code>SPC m n</code> | Comint next input | <span class="emacs-key"><code>M-n</code></span> | `comint-next-input` · Comint buffer |
| <code>SPC c SPC .</code> | Comint insert previous argument | <span class="emacs-key"><code>C-c .</code></span> | `comint-insert-previous-argument` · Comint buffer |
| <code>SPC c l</code> | Config Load | <span class="emacs-key"><code>C-c C-l</code></span> | `comint-dynamic-list-input-ring` · Comint buffer |
