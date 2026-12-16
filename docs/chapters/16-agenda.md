# Org agenda

Agenda gathers your Org files into a date view. Change entries from the agenda without leaving it; bulk actions apply to marked lines.

<div class="diagram"><p class="diagram-title">Agenda day</p><div class="flow"><div class="node accent"><code>SPC c SPC o SPC a</code><small>open agenda</small></div><span class="arrow">→</span><div class="node"><code>. / j / w</code><small>today / date / week</small></div><span class="arrow">→</span><div class="node"><code>RET</code><small>visit entry</small></div><span class="arrow">→</span><div class="node"><code>SPC c s</code><small>reschedule</small></div><span class="arrow">→</span><div class="node"><code>SPC c w</code><small>refile</small></div><span class="arrow">→</span><div class="node"><code>g</code><small>refresh</small></div></div><p class="flow-caption">m marks an entry; B runs bulk action. u/U/%/* unmark or mark. F toggles follow mode.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Today | `.` | Jump to today |
| Date / day / week / year | `j` / `d` / `w` / `y` | Views |
| Earlier / later | `b` / `f` | Shift period |
| Visit entry | `RET` | Source buffer |
| Show and scroll | `SPC` | Preview |
| Cycle TODO | `t` | — |
| Priority / tags | `,` / `:` | — |
| Schedule / deadline | <code>SPC c s</code> / <code>SPC c d</code> | — |
| Refile | <code>SPC c w</code> | Move entry |
| Mark / bulk action | `m` / `B` | Batch |
| Archive | `a` / `$` | Done/archive |
| Refresh | `g` / `r` | Rebuild |
| Follow mode | `F` | Show context |

## How to

1. Open: <code>SPC c SPC o SPC a</code>.
2. Go to today: `.`. Move days: `f` / `b`.
3. Reschedule: <code>SPC c s</code> on entry.
4. Mark several entries with `m`, then `B` for bulk action.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>.</code> | Org agenda goto today | <span class="emacs-key"><code>.</code></span> | `org-agenda-goto-today` · Agenda buffer |
| <code>j</code> | Org agenda goto date | <span class="emacs-key"><code>j</code></span> | `org-agenda-goto-date` · Agenda buffer |
| <code>d</code> | Org agenda day view | <span class="emacs-key"><code>d</code></span> | `org-agenda-day-view` · Agenda buffer |
| <code>w</code> | Org agenda week view | <span class="emacs-key"><code>w</code></span> | `org-agenda-week-view` · Agenda buffer |
| <code>y</code> | Org agenda year view | <span class="emacs-key"><code>y</code></span> | `org-agenda-year-view` · Agenda buffer |
| <code>b</code> | Org agenda earlier | <span class="emacs-key"><code>b</code></span> | `org-agenda-earlier` · Agenda buffer |
| <code>f</code> | Org agenda later | <span class="emacs-key"><code>f</code></span> | `org-agenda-later` · Agenda buffer |
| <code>RET</code> | Org agenda switch to | <span class="emacs-key"><code>RET</code></span> | `org-agenda-switch-to` · Agenda buffer |
| <code>TAB</code> | Org agenda goto | <span class="emacs-key"><code>TAB</code></span> | `org-agenda-goto` · Agenda buffer |
| <code>SPC</code> | Org agenda show and scroll up | <span class="emacs-key"><code>SPC</code></span> | `org-agenda-show-and-scroll-up` · Agenda buffer |
| <code>t</code> | Org agenda todo | <span class="emacs-key"><code>t</code></span> | `org-agenda-todo` · Agenda buffer |
| <code>,</code> | Org agenda priority | <span class="emacs-key"><code>,</code></span> | `org-agenda-priority` · Agenda buffer |
| <code>:</code> | Org agenda set tags | <span class="emacs-key"><code>:</code></span> | `org-agenda-set-tags` · Agenda buffer |
| <code>SPC c s</code> | Org agenda schedule | <span class="emacs-key"><code>C-c C-s</code></span> | `org-agenda-schedule` · Agenda buffer |
| <code>SPC c d</code> | Org agenda deadline | <span class="emacs-key"><code>C-c C-d</code></span> | `org-agenda-deadline` · Agenda buffer |
| <code>SPC c w</code> | Org agenda refile | <span class="emacs-key"><code>C-c C-w</code></span> | `org-agenda-refile` · Agenda buffer |
| <code>m</code> | Org agenda bulk mark | <span class="emacs-key"><code>m</code></span> | `org-agenda-bulk-mark` · Agenda buffer |
| <code>u</code> | Org agenda bulk unmark | <span class="emacs-key"><code>u</code></span> | `org-agenda-bulk-unmark` · Agenda buffer |
| <code>U</code> | Org agenda bulk unmark all | <span class="emacs-key"><code>U</code></span> | `org-agenda-bulk-unmark-all` · Agenda buffer |
| <code>%</code> | Org agenda bulk mark regexp | <span class="emacs-key"><code>%</code></span> | `org-agenda-bulk-mark-regexp` · Agenda buffer |
| <code>*</code> | Org agenda bulk mark all | <span class="emacs-key"><code>*</code></span> | `org-agenda-bulk-mark-all` · Agenda buffer |
| <code>B</code> | Org agenda bulk action | <span class="emacs-key"><code>B</code></span> | `org-agenda-bulk-action` · Agenda buffer |
| <code>a</code> | Org agenda archive default with confirmation | <span class="emacs-key"><code>a</code></span> | `org-agenda-archive-default-with-confirmation` · Agenda buffer |
| <code>$</code> | Org agenda archive | <span class="emacs-key"><code>$</code></span> | `org-agenda-archive` · Agenda buffer |
| <code>z</code> | Org agenda add note | <span class="emacs-key"><code>z</code></span> | `org-agenda-add-note` · Agenda buffer |
| <code>SPC c x SPC TAB</code> | Org agenda clock in | <span class="emacs-key"><code>C-c C-x TAB</code></span> | `org-agenda-clock-in` · Agenda buffer |
| <code>SPC c x o</code> | Org agenda clock out | <span class="emacs-key"><code>C-c C-x C-o</code></span> | `org-agenda-clock-out` · Agenda buffer |
| <code>g</code> | Org agenda redo all | <span class="emacs-key"><code>g</code></span> | `org-agenda-redo-all` · Agenda buffer |
| <code>r</code> | Org agenda redo | <span class="emacs-key"><code>r</code></span> | `org-agenda-redo` · Agenda buffer |
| <code>F</code> | Org agenda follow mode | <span class="emacs-key"><code>F</code></span> | `org-agenda-follow-mode` · Agenda buffer |
| <code>v</code> | Org agenda view mode dispatch | <span class="emacs-key"><code>v</code></span> | `org-agenda-view-mode-dispatch` · Agenda buffer |
| <code>q</code> | Org agenda quit | <span class="emacs-key"><code>q</code></span> | `org-agenda-quit` · Agenda buffer |
