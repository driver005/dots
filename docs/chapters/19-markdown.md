# Markdown

Markdown mode inserts syntax with <code>SPC c s</code> prefixes, previews with <code>SPC c c</code>, and edits code blocks in isolation. <code>SPC c s</code> is insert, <code>SPC c x</code> is toggle/display.

<div class="diagram"><p class="diagram-title">Write, preview, export</p><div class="flow"><div class="node accent"><code>SPC c s SPC b / SPC c s SPC i / SPC c s SPC l</code><small>bold, italic, link</small></div><span class="arrow">→</span><div class="node"><code>SPC c c SPC p</code><small>preview</small></div><span class="arrow">→</span><div class="node"><code>SPC c c SPC e</code><small>export</small></div><span class="arrow">→</span><div class="node"><code>SPC c c SPC l</code><small>live preview</small></div></div><p class="flow-caption">SPC c SPC ' edits the code block under point in its own buffer. SPC c o follows a link. SPC c x x toggles a checkbox.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Fold heading | `TAB` | Visibility |
| Bold / italic | <code>SPC c s SPC b</code> / <code>SPC c s SPC i</code> | Wrap region |
| Strikethrough | <code>SPC c s SPC s</code> | — |
| Link | <code>SPC c s SPC l</code> | — |
| Footnote | <code>SPC c s SPC f</code> | — |
| Heading | <code>SPC c s SPC h</code>, or `1`…`6` | dwim or level |
| Table | <code>SPC c s SPC t</code> | Insert table |
| Code block | <code>SPC c s SPC C</code> | Fence |
| Blockquote / pre | <code>SPC c s SPC q</code> / <code>SPC c s SPC p</code> | — |
| Checkbox | <code>SPC c s SPC [</code> / <code>SPC c x x</code> | Insert / toggle |
| Preview | <code>SPC c c SPC p</code> | Browser |
| Live preview | <code>SPC c c SPC l</code> | Mode |
| Export | <code>SPC c c SPC e</code> | — |
| Edit code block | <code>SPC c SPC '</code> | Dedicated buffer |
| Follow link | <code>SPC c o</code> | — |

## How to

1. Insert a heading: <code>SPC c s SPC h</code>, type, `RET`.
2. Bold a word: select it, <code>SPC c s SPC b</code>.
3. Preview: <code>SPC c c SPC p</code>. Export: <code>SPC c c SPC e</code>.
4. Edit code block: <code>SPC c SPC '</code>, edit, finish.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>TAB</code> | Markdown cycle | <span class="emacs-key"><code>TAB</code></span> | `markdown-cycle` · Current buffer |
| <code>SPC c s SPC b</code> | Markdown insert bold | <span class="emacs-key"><code>C-c C-s b</code></span> | `markdown-insert-bold` · Current buffer |
| <code>SPC c s SPC i</code> | Markdown insert italic | <span class="emacs-key"><code>C-c C-s i</code></span> | `markdown-insert-italic` · Current buffer |
| <code>SPC c s SPC s</code> | Markdown insert strike through | <span class="emacs-key"><code>C-c C-s s</code></span> | `markdown-insert-strike-through` · Current buffer |
| <code>SPC c s SPC l</code> | Markdown insert link | <span class="emacs-key"><code>C-c C-s l</code></span> | `markdown-insert-link` · Current buffer |
| <code>SPC c s SPC f</code> | Markdown insert footnote | <span class="emacs-key"><code>C-c C-s f</code></span> | `markdown-insert-footnote` · Current buffer |
| <code>SPC c s SPC h</code> | Markdown insert header dwim | <span class="emacs-key"><code>C-c C-s h</code></span> | `markdown-insert-header-dwim` · Current buffer |
| <code>SPC c s SPC 1</code> | Markdown insert header atx 1 | <span class="emacs-key"><code>C-c C-s 1</code></span> | `markdown-insert-header-atx-1` · Current buffer |
| <code>SPC c s SPC 2</code> | Markdown insert header atx 2 | <span class="emacs-key"><code>C-c C-s 2</code></span> | `markdown-insert-header-atx-2` · Current buffer |
| <code>SPC c s SPC 3</code> | Markdown insert header atx 3 | <span class="emacs-key"><code>C-c C-s 3</code></span> | `markdown-insert-header-atx-3` · Current buffer |
| <code>SPC c s SPC 4</code> | Markdown insert header atx 4 | <span class="emacs-key"><code>C-c C-s 4</code></span> | `markdown-insert-header-atx-4` · Current buffer |
| <code>SPC c s SPC 5</code> | Markdown insert header atx 5 | <span class="emacs-key"><code>C-c C-s 5</code></span> | `markdown-insert-header-atx-5` · Current buffer |
| <code>SPC c s SPC 6</code> | Markdown insert header atx 6 | <span class="emacs-key"><code>C-c C-s 6</code></span> | `markdown-insert-header-atx-6` · Current buffer |
| <code>SPC c s SPC t</code> | Markdown insert table | <span class="emacs-key"><code>C-c C-s t</code></span> | `markdown-insert-table` · Current buffer |
| <code>SPC c s SPC C</code> | Markdown insert gfm code block | <span class="emacs-key"><code>C-c C-s C</code></span> | `markdown-insert-gfm-code-block` · Current buffer |
| <code>SPC c s SPC q</code> | Markdown insert blockquote | <span class="emacs-key"><code>C-c C-s q</code></span> | `markdown-insert-blockquote` · Current buffer |
| <code>SPC c s SPC p</code> | Markdown insert pre | <span class="emacs-key"><code>C-c C-s p</code></span> | `markdown-insert-pre` · Current buffer |
| <code>SPC c s SPC [</code> | Markdown insert gfm checkbox | <span class="emacs-key"><code>C-c C-s [</code></span> | `markdown-insert-gfm-checkbox` · Current buffer |
| <code>SPC c x x</code> | Markdown toggle gfm checkbox | <span class="emacs-key"><code>C-c C-x C-x</code></span> | `markdown-toggle-gfm-checkbox` · Current buffer |
| <code>SPC c x SPC TAB</code> | Markdown toggle inline images | <span class="emacs-key"><code>C-c C-x TAB</code></span> | `markdown-toggle-inline-images` · Current buffer |
| <code>SPC c x SPC l</code> | Markdown promote | <span class="emacs-key"><code>C-c C-x l</code></span> | `markdown-promote` · Current buffer |
| <code>SPC c c SPC p</code> | Markdown preview | <span class="emacs-key"><code>C-c C-c p</code></span> | `markdown-preview` · Current buffer |
| <code>SPC c c SPC v</code> | Markdown export and preview | <span class="emacs-key"><code>C-c C-c v</code></span> | `markdown-export-and-preview` · Current buffer |
| <code>SPC c c SPC e</code> | Markdown export | <span class="emacs-key"><code>C-c C-c e</code></span> | `markdown-export` · Current buffer |
| <code>SPC c c SPC l</code> | Markdown live preview mode | <span class="emacs-key"><code>C-c C-c l</code></span> | `markdown-live-preview-mode` · Current buffer |
| <code>SPC c c SPC r</code> | Markdown toc generate or refresh toc | <span class="emacs-key"><code>C-c C-c r</code></span> | `markdown-toc-generate-or-refresh-toc` · Current buffer |
| <code>SPC c c SPC &#124;</code> | Markdown table convert region | <span class="emacs-key"><code>C-c C-c &#124;</code></span> | `markdown-table-convert-region` · Current buffer |
| <code>SPC c SPC '</code> | Markdown edit code block | <span class="emacs-key"><code>C-c '</code></span> | `markdown-edit-code-block` · Current buffer |
| <code>SPC c o</code> | Markdown follow thing at point | <span class="emacs-key"><code>C-c C-o</code></span> | `markdown-follow-thing-at-point` · Current buffer |
| <code>SPC x SPC n SPC s</code> | Markdown narrow to subtree | <span class="emacs-key"><code>C-x n s</code></span> | `markdown-narrow-to-subtree` · Current buffer |
