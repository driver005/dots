# Help buffers

Help and Helpful buffers are clickable docs with a back stack. `RET` follows a link; `l` or <code>SPC c b</code> goes back; <code>SPC c f</code> goes forward. `s` views source; `c` customizes.

<div class="diagram"><p class="diagram-title">Help navigation</p><div class="flow"><div class="node accent"><code>Link</code><small>under point</small></div><span class="arrow">→</span><div class="node"><code>RET</code><small>follow</small></div><span class="arrow">→</span><div class="node"><code>l / SPC c b</code><small>back</small></div><span class="arrow">→</span><div class="node"><code>SPC c f</code><small>forward</small></div><span class="arrow">→</span><div class="node"><code>q</code><small>quit</small></div></div><p class="flow-caption">s opens source. c opens customize. i jumps to Info. r removes a hook at point. g reverts the help buffer.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Follow link | `RET` | Symbol, source, doc |
| Next / previous button | `TAB` / `S-TAB` | — |
| Back | `l` or <code>SPC c b</code> | Help stack |
| Forward | <code>SPC c f</code> | — |
| View source | `s` | Definition file |
| Customize | `c` | Variables at point |
| Info manual | `i` | Goto info |
| Remove hook at point | `r` | Remove function from hook |
| Quit | `q` | — |

## How to

1. From a help buffer, `RET` follows the link under cursor.
2. Jump back: `l`. Forward again: <code>SPC c f</code>.
3. See source: `s`.
4. Close: `q`.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>TAB</code> | Forward button | <span class="emacs-key"><code>TAB</code></span> | `forward-button` · Current buffer |
| <code>l</code> | Help go back | <span class="emacs-key"><code>l</code></span> | `help-go-back` · Help/Info buffer |
| <code>SPC c b</code> | Help go back | <span class="emacs-key"><code>C-c C-b</code></span> | `help-go-back` · Help/Info buffer |
| <code>SPC c f</code> | Help go forward | <span class="emacs-key"><code>C-c C-f</code></span> | `help-go-forward` · Help/Info buffer |
| <code>s</code> | Help view source | <span class="emacs-key"><code>s</code></span> | `help-view-source` · Help/Info buffer |
| <code>c</code> | Help customize | <span class="emacs-key"><code>c</code></span> | `help-customize` · Help/Info buffer |
| <code>i</code> | Help goto info | <span class="emacs-key"><code>i</code></span> | `help-goto-info` · Help/Info buffer |
| <code>r</code> | Remove hook at point | <span class="emacs-key"><code>r</code></span> | `remove-hook-at-point` · Current buffer |
| <code>g</code> | Revert buffer | <span class="emacs-key"><code>g</code></span> | `revert-buffer` · Redisplay |
| <code>q</code> | Quit window | <span class="emacs-key"><code>q</code></span> | `quit-window` · Current buffer |
