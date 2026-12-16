# Org agenda

Agenda gathers your Org files into a date view. Change entries from the agenda without leaving it; bulk actions apply to marked lines.

<div class="diagram"><p class="diagram-title">Agenda day</p><div class="flow"><div class="node accent"><code>C-c o a</code><small>open agenda</small></div><span class="arrow">→</span><div class="node"><code>. / j / w</code><small>today / date / week</small></div><span class="arrow">→</span><div class="node"><code>RET</code><small>visit entry</small></div><span class="arrow">→</span><div class="node"><code>C-c C-s</code><small>reschedule</small></div><span class="arrow">→</span><div class="node"><code>C-c C-w</code><small>refile</small></div><span class="arrow">→</span><div class="node"><code>g</code><small>refresh</small></div></div><p class="flow-caption">m marks an entry; B runs bulk action. u/U/%/* unmark or mark. F toggles follow mode.</p></div>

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
| Schedule / deadline | `C-c C-s` / `C-c C-d` | — |
| Refile | `C-c C-w` | Move entry |
| Mark / bulk action | `m` / `B` | Batch |
| Archive | `a` / `$` | Done/archive |
| Refresh | `g` / `r` | Rebuild |
| Follow mode | `F` | Show context |

## How to

1. Open: `C-c o a`.
2. Go to today: `.`. Move days: `f` / `b`.
3. Reschedule: `C-c C-s` on entry.
4. Mark several entries with `m`, then `B` for bulk action.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `.` | `org-agenda-goto-today` | Agenda buffer |
| `j` | `org-agenda-goto-date` | Agenda buffer |
| `d` | `org-agenda-day-view` | Agenda buffer |
| `w` | `org-agenda-week-view` | Agenda buffer |
| `y` | `org-agenda-year-view` | Agenda buffer |
| `b` | `org-agenda-earlier` | Agenda buffer |
| `f` | `org-agenda-later` | Agenda buffer |
| `RET` | `org-agenda-switch-to` | Agenda buffer |
| `TAB` | `org-agenda-goto` | Agenda buffer |
| `SPC` | `org-agenda-show-and-scroll-up` | Agenda buffer |
| `t` | `org-agenda-todo` | Agenda buffer |
| `,` | `org-agenda-priority` | Agenda buffer |
| `:` | `org-agenda-set-tags` | Agenda buffer |
| `C-c C-s` | `org-agenda-schedule` | Agenda buffer |
| `C-c C-d` | `org-agenda-deadline` | Agenda buffer |
| `C-c C-w` | `org-agenda-refile` | Agenda buffer |
| `m` | `org-agenda-bulk-mark` | Agenda buffer |
| `u` | `org-agenda-bulk-unmark` | Agenda buffer |
| `U` | `org-agenda-bulk-unmark-all` | Agenda buffer |
| `%` | `org-agenda-bulk-mark-regexp` | Agenda buffer |
| `*` | `org-agenda-bulk-mark-all` | Agenda buffer |
| `B` | `org-agenda-bulk-action` | Agenda buffer |
| `a` | `org-agenda-archive-default-with-confirmation` | Agenda buffer |
| `$` | `org-agenda-archive` | Agenda buffer |
| `z` | `org-agenda-add-note` | Agenda buffer |
| `C-c C-x TAB` | `org-agenda-clock-in` | Agenda buffer |
| `C-c C-x C-o` | `org-agenda-clock-out` | Agenda buffer |
| `g` | `org-agenda-redo-all` | Agenda buffer |
| `r` | `org-agenda-redo` | Agenda buffer |
| `F` | `org-agenda-follow-mode` | Agenda buffer |
| `v` | `org-agenda-view-mode-dispatch` | Agenda buffer |
| `q` | `org-agenda-quit` | Agenda buffer |
