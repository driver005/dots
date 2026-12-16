# Minibuffer (Vertico)

Every prompt is a minibuffer with Vertico candidates. `RET` enters folders or accepts files. `C-j` accepts the current candidate and exits; if it is a folder, find-file opens Dired.

<div class="diagram"><p class="diagram-title">Inside a find-file prompt</p><div class="branches"><div class="branch"><p class="branch-label">folder highlighted</p><div class="node"><code>RET</code><small>enter folder</small></div><div class="node"><code>C-j</code><small>accept → Dired</small></div></div><div class="branch"><p class="branch-label">file highlighted</p><div class="node"><code>RET</code><small>accept file</small></div><div class="node"><code>C-j</code><small>accept candidate</small></div></div><div class="branch"><p class="branch-label">candidate list</p><div class="node"><code>C-n / C-p</code><small>move down / up</small></div><div class="node"><code>TAB</code><small>insert candidate</small></div></div><div class="branch"><p class="branch-label">old prompt</p><div class="node"><code>M-n / M-p</code><small>previous / next</small></div><div class="node"><code>M-r</code><small>search history</small></div></div></div><p class="flow-caption">C-g cancels. M-RET accepts what you typed instead of the candidate. DEL removes a char, M-DEL removes a path element.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Enter folder / accept file | `RET` | vertico-directory-enter |
| Accept candidate and exit | `C-j` | Folder becomes Dired |
| Insert candidate into prompt | `TAB` | Keep editing |
| Move candidates | `C-n` / `C-p` | Also arrows |
| Previous prompts | `M-n` / `M-p` | History |
| Search prompt history | `M-r` | consult-history |
| Preview candidate | `M-.` | Embark preview |
| Accept typed text | `M-RET` | Ignore candidate |
| Complete earlier input | `C-x <up>` / `C-x <down>` | History / defaults |
| Cancel prompt | `C-g` | Leave without changes |

## How to

1. Open file: `C-x C-f`, type part of path; `RET` opens file or enters folder.
2. Open folder in Dired instead: `C-j` on highlighted folder.
3. Reuse an old prompt: `M-p` or `M-r` search history.
4. Cancel: `C-g`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `RET` | `vertico-directory-enter` | Enter folder / accept file |
| `C-j` | `vertico-exit` | Accept candidate; folder → Dired |
| `TAB` | `vertico-insert` | Insert candidate into prompt |
| `C-n / C-p` | `vertico-next / vertico-previous` | Next / previous candidate |
| `C-v / M-v` | `vertico-scroll-up / vertico-scroll-down` | Scroll candidates |
| `M-n / M-p` | `next-history-element / previous-history-element` | Prompt history |
| `M-r / M-s` | `consult-history` | Search prompt history |
| `M-.` | `my/embark-preview` | Preview candidate |
| `DEL` | `vertico-directory-delete-char` | Delete character |
| `M-DEL` | `vertico-directory-delete-word` | Delete path element |
| `M-RET` | `vertico-exit-input` | Accept typed input, not candidate |
| `C-x <up> / C-x <down>` | `minibuffer-complete-history / defaults` | Fill from earlier input |
| `C-g` | `minibuffer-keyboard-quit` | Abort |
| `C-w / C-y` | `kill-region / yank` | Edit prompt text |
| `SPC / ?` | `self-insert-command` | Literal space / question mark |
| `M-<` | `minibuffer-beginning-of-buffer` | Start of prompt |
