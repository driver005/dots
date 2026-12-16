# Windows and frames

A window shows a buffer inside the current frame. A frame is an OS window. Splitting shows more buffers at once; <code>SPC x SPC 1</code> cleans up.

<div class="diagram"><p class="diagram-title">Split directions</p><div class="split-grid"><div class="split-card"><p class="split-label"><code>SPC x SPC 2</code> split below</p><div class="split-h"><div class="pane">current</div><div class="pane accent">new</div></div></div><div class="split-card"><p class="split-label"><code>SPC x SPC 3</code> split right</p><div class="split-v"><div class="pane">current</div><div class="pane accent">new</div></div></div></div><p class="flow-caption">SPC x SPC w SPC 2 / SPC x SPC w SPC 3 split the frame root. SPC x SPC o jumps by label. SPC x SPC 1 keeps only this window.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Jump to another window | <code>SPC x SPC o</code> | ace-window labels; type a label |
| Split current window | <code>SPC x SPC 2</code> / <code>SPC x SPC 3</code> | Below / right |
| Split frame root | <code>SPC x SPC w SPC 2</code> / <code>SPC x SPC w SPC 3</code> | Ignores side windows |
| Close other windows | <code>SPC x SPC 1</code> | Keep this one |
| Close this window | <code>SPC x SPC 0</code> | — |
| Open file in other window | <code>SPC x SPC 4 SPC f</code> | find-file-other-window |
| Switch buffer in other window | <code>SPC x SPC 4 SPC b</code> | consult-buffer |
| New / switch frame | <code>SPC x SPC 5 SPC 2</code> / <code>SPC x SPC 5 SPC o</code> | OS window |
| Tabs | <code>SPC x SPC t SPC 2</code> / <code>SPC x SPC t SPC o</code> / <code>SPC x SPC t SPC 0</code> | New / next / close |
| Balance | <code>SPC x SPC +</code> | Equal sizes |
| Fit to buffer | <code>SPC x SPC w SPC -</code> | Shrink window |

## How to

1. Split right: <code>SPC x SPC 3</code>. Move between panes: <code>SPC x SPC o</code>, press the label.
2. Open a file in a fresh window: <code>SPC x SPC 4 SPC f</code>.
3. Clean layout: <code>SPC x SPC 1</code>.
4. New OS window: <code>SPC x SPC 5 SPC 2</code>.
5. Equalize panes: <code>SPC x SPC +</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC x SPC o</code> | X-Other window | <span class="emacs-key"><code>C-x o</code></span> | `ace-window` · Window layout |
| <code>SPC x SPC 0</code> | X-Delete window 0 | <span class="emacs-key"><code>C-x 0</code></span> | `delete-window` · Current buffer |
| <code>SPC x SPC 1</code> | X-Only window 1 | <span class="emacs-key"><code>C-x 1</code></span> | `delete-other-windows` · Current buffer |
| <code>SPC x SPC 2</code> | X-Split below 2 | <span class="emacs-key"><code>C-x 2</code></span> | `split-window-below` · Window layout |
| <code>SPC x SPC 3</code> | X-Split right 3 | <span class="emacs-key"><code>C-x 3</code></span> | `split-window-right` · Window layout |
| <code>SPC x SPC O</code> | X-Other window backward | <span class="emacs-key"><code>C-x O</code></span> | `other-window-backward` · Window layout |
| <code>SPC x SPC w SPC 2</code> | Split root window below | <span class="emacs-key"><code>C-x w 2</code></span> | `split-root-window-below` · Window layout |
| <code>SPC x SPC w SPC 3</code> | Split root window right | <span class="emacs-key"><code>C-x w 3</code></span> | `split-root-window-right` · Window layout |
| <code>SPC x SPC +</code> | X-Balance windows | <span class="emacs-key"><code>C-x +</code></span> | `balance-windows` · Window layout |
| <code>SPC x SPC ^</code> | X-Grow height | <span class="emacs-key"><code>C-x ^</code></span> | `enlarge-window` · Window layout |
| <code>SPC x SPC }</code> | X-Grow width | <span class="emacs-key"><code>C-x }</code></span> | `enlarge-window-horizontally` · Window layout |
| <code>SPC x SPC {</code> | X-Shrink width | <span class="emacs-key"><code>C-x {</code></span> | `shrink-window-horizontally` · Window layout |
| <code>SPC x SPC -</code> | X-Shrink to fit | <span class="emacs-key"><code>C-x -</code></span> | `shrink-window-if-larger-than-buffer` · Window layout |
| <code>SPC x SPC w SPC -</code> | Window fit | <span class="emacs-key"><code>C-x w -</code></span> | `fit-window-to-buffer` · Window layout |
| <code>SPC x SPC w SPC q</code> | Window quit | <span class="emacs-key"><code>C-x w q</code></span> | `quit-window` · Current buffer |
| <code>SPC x SPC 4 SPC f</code> | X-4 File other window | <span class="emacs-key"><code>C-x 4 f</code></span> | `find-file-other-window` · Current buffer |
| <code>SPC x SPC 4 SPC b</code> | X-4 Buffer other window | <span class="emacs-key"><code>C-x 4 b</code></span> | `consult-buffer-other-window` · Vertico |
| <code>SPC x SPC 4 SPC d</code> | X-4 Dired other window | <span class="emacs-key"><code>C-x 4 d</code></span> | `dired-other-window` · Dired |
| <code>SPC x SPC 5 SPC 2</code> | Frame new 2 | <span class="emacs-key"><code>C-x 5 2</code></span> | `make-frame-command` · Frame |
| <code>SPC x SPC 5 SPC o</code> | Other frame | <span class="emacs-key"><code>C-x 5 o</code></span> | `other-frame` · Frame |
| <code>SPC x SPC 5 SPC 0</code> | Delete frame | <span class="emacs-key"><code>C-x 5 0</code></span> | `delete-frame` · Current buffer |
| <code>SPC x SPC 5 SPC 1</code> | Only frame | <span class="emacs-key"><code>C-x 5 1</code></span> | `delete-other-frames` · Current buffer |
| <code>SPC x SPC t SPC 2</code> | X-t new tab | <span class="emacs-key"><code>C-x t 2</code></span> | `tab-new` · Current buffer |
| <code>SPC x SPC t SPC o</code> | Next tab | <span class="emacs-key"><code>C-x t o</code></span> | `tab-next` · Current buffer |
| <code>SPC x SPC t SPC 0</code> | Close tab | <span class="emacs-key"><code>C-x t 0</code></span> | `tab-close` · Current buffer |
