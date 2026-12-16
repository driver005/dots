# Markdown

Markdown mode inserts syntax with `C-c C-s` prefixes, previews with `C-c C-c`, and edits code blocks in isolation. `C-c C-s` is insert, `C-c C-x` is toggle/display.

<div class="diagram"><p class="diagram-title">Write, preview, export</p><div class="flow"><div class="node accent"><code>C-c C-s b / i / l</code><small>bold, italic, link</small></div><span class="arrow">→</span><div class="node"><code>C-c C-c p</code><small>preview</small></div><span class="arrow">→</span><div class="node"><code>C-c C-c e</code><small>export</small></div><span class="arrow">→</span><div class="node"><code>C-c C-c l</code><small>live preview</small></div></div><p class="flow-caption">C-c ' edits the code block under point in its own buffer. C-c C-o follows a link. C-c C-x C-x toggles a checkbox.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Fold heading | `TAB` | Visibility |
| Bold / italic | `C-c C-s b` / `C-c C-s i` | Wrap region |
| Strikethrough | `C-c C-s s` | — |
| Link | `C-c C-s l` | — |
| Footnote | `C-c C-s f` | — |
| Heading | `C-c C-s h`, or `1`…`6` | dwim or level |
| Table | `C-c C-s t` | Insert table |
| Code block | `C-c C-s C` | Fence |
| Blockquote / pre | `C-c C-s q` / `C-c C-s p` | — |
| Checkbox | `C-c C-s [` / `C-c C-x C-x` | Insert / toggle |
| Preview | `C-c C-c p` | Browser |
| Live preview | `C-c C-c l` | Mode |
| Export | `C-c C-c e` | — |
| Edit code block | `C-c '` | Dedicated buffer |
| Follow link | `C-c C-o` | — |

## How to

1. Insert a heading: `C-c C-s h`, type, `RET`.
2. Bold a word: select it, `C-c C-s b`.
3. Preview: `C-c C-c p`. Export: `C-c C-c e`.
4. Edit code block: `C-c '`, edit, finish.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `TAB` | `markdown-cycle` | Current buffer |
| `C-c C-s b` | `markdown-insert-bold` | Current buffer |
| `C-c C-s i` | `markdown-insert-italic` | Current buffer |
| `C-c C-s s` | `markdown-insert-strike-through` | Current buffer |
| `C-c C-s l` | `markdown-insert-link` | Current buffer |
| `C-c C-s f` | `markdown-insert-footnote` | Current buffer |
| `C-c C-s h` | `markdown-insert-header-dwim` | Current buffer |
| `C-c C-s 1` | `markdown-insert-header-atx-1` | Current buffer |
| `C-c C-s 2` | `markdown-insert-header-atx-2` | Current buffer |
| `C-c C-s 3` | `markdown-insert-header-atx-3` | Current buffer |
| `C-c C-s 4` | `markdown-insert-header-atx-4` | Current buffer |
| `C-c C-s 5` | `markdown-insert-header-atx-5` | Current buffer |
| `C-c C-s 6` | `markdown-insert-header-atx-6` | Current buffer |
| `C-c C-s t` | `markdown-insert-table` | Current buffer |
| `C-c C-s C` | `markdown-insert-gfm-code-block` | Current buffer |
| `C-c C-s q` | `markdown-insert-blockquote` | Current buffer |
| `C-c C-s p` | `markdown-insert-pre` | Current buffer |
| `C-c C-s [` | `markdown-insert-gfm-checkbox` | Current buffer |
| `C-c C-x C-x` | `markdown-toggle-gfm-checkbox` | Current buffer |
| `C-c C-x TAB` | `markdown-toggle-inline-images` | Current buffer |
| `C-c C-x l` | `markdown-promote` | Current buffer |
| `C-c C-c p` | `markdown-preview` | Current buffer |
| `C-c C-c v` | `markdown-export-and-preview` | Current buffer |
| `C-c C-c e` | `markdown-export` | Current buffer |
| `C-c C-c l` | `markdown-live-preview-mode` | Current buffer |
| `C-c C-c r` | `markdown-toc-generate-or-refresh-toc` | Current buffer |
| <code>C-c C-c &#124;</code> | `markdown-table-convert-region` | Current buffer |
| `C-c '` | `markdown-edit-code-block` | Current buffer |
| `C-c C-o` | `markdown-follow-thing-at-point` | Current buffer |
| `C-x n s` | `markdown-narrow-to-subtree` | Current buffer |
