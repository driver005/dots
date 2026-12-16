# Jump and lookup

xref follows code meaning. <code>SPC m g SPC .</code> asks for a definition, <code>SPC m ?</code> lists references, <code>SPC m ,</code> walks back. <code>SPC m .</code> is Embark: actions on the thing at point, not definition.

<div class="diagram"><p class="diagram-title">Symbol loop</p><div class="flow"><div class="node accent"><code>Symbol</code><small>under point</small></div><span class="arrow">→</span><div class="node"><code>SPC m g SPC .</code><small>definition</small></div><span class="arrow">→</span><div class="node"><code>SPC m ?</code><small>references</small></div><span class="arrow">→</span><div class="node"><code>SPC m ,</code><small>back</small></div></div><p class="flow-caption">SPC m g SPC i lists symbols in this file through Vertico. SPC m g SPC o lists the outline.</p></div>

## Pick between

| Need | Use | What happens |
| --- | --- | --- |
| Definition | <code>SPC m g SPC .</code> | xref jump or results list |
| Definition other window | <code>SPC x SPC 4 SPC .</code> | Opens a split |
| References | <code>SPC m ?</code> | xref results buffer |
| Symbols in file | <code>SPC m g SPC i</code> | Imenu via Vertico |
| Outline | <code>SPC m g SPC o</code> | consult-outline |
| Next / previous error | <code>SPC m g SPC n</code> / <code>SPC m g SPC p</code> | Jump to diagnostic |
| Next error also | <code>SPC x SPC &#96;</code> | Same idea |
| Back / forward | <code>SPC m ,</code> / <code>SPC g ,</code> | xref history |
| Context action | <code>SPC m .</code> | Embark, not definition |
| Look up online | <code>SPC c SPC A SPC o</code> | Browser |

## How to

1. On a function call: <code>SPC m g SPC .</code> jumps to it. <code>SPC m ,</code> returns.
2. Find callers: <code>SPC m ?</code>, pick from results, `RET` jumps.
3. See the file outline: <code>SPC m g SPC i</code>, type part of a name, `RET`.
4. Need a different action on the symbol: <code>SPC m .</code> (Embark).

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC m g SPC .</code> | Go dot definition | <span class="emacs-key"><code>M-g .</code></span> | `xref-find-definitions` · xref results |
| <code>SPC x SPC 4 SPC .</code> | Go dot other window | <span class="emacs-key"><code>C-x 4 .</code></span> | `xref-find-definitions-other-window` · xref results |
| <code>SPC m ?</code> | References who? | <span class="emacs-key"><code>M-?</code></span> | `xref-find-references` · xref results |
| <code>SPC m ,</code> | Comma back | <span class="emacs-key"><code>M-,</code></span> | `xref-go-back` · xref results |
| <code>SPC g ,</code> | Comma forward | <span class="emacs-key"><code>C-M-,</code></span> | `xref-go-forward` · xref results |
| <code>SPC m g SPC i</code> | Go imenu | <span class="emacs-key"><code>M-g i</code></span> | `consult-imenu` · Vertico |
| <code>SPC m g SPC o</code> | Go outline | <span class="emacs-key"><code>M-g o</code></span> | `consult-outline` · Vertico |
| <code>SPC m g SPC n</code> | Go next error | <span class="emacs-key"><code>M-g n</code></span> | `next-error` · Source location |
| <code>SPC m g SPC p</code> | Go prev error | <span class="emacs-key"><code>M-g p</code></span> | `previous-error` · Source location |
| <code>SPC x SPC &#96;</code> | Backtick next error | <span class="emacs-key"><code>C-x &#96;</code></span> | `next-error` · Source location |
| <code>SPC m .</code> | Meta dot action | <span class="emacs-key"><code>M-.</code></span> | `embark-dwim` · Context action |
| <code>SPC c SPC K</code> | Config Keys | <span class="emacs-key"><code>C-c K</code></span> | `key-assist` · Key list buffer |
| <code>SPC c SPC A SPC o</code> | AI online lookup | <span class="emacs-key"><code>C-c A o</code></span> | `+lookup/online-at-point` · Current buffer |
| <code>SPC c SPC A SPC O</code> | AI pick provider | <span class="emacs-key"><code>C-c A O</code></span> | `+lookup/online-select-provider` · Current buffer |
