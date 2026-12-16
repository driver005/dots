# Minibuffer (Vertico)

Every prompt is a small menu. `RET` descends, `C-j` accepts.

| Want | Use |
| --- | --- |
| Enter folder / accept file | `RET` |
| Accept candidate; folder opens Dired | `C-j` |
| Insert candidate into prompt | `TAB` |
| Next / previous candidate | `C-n` / `C-p` |
| Previous prompts | `M-n` / `M-p` |
| Search prompt history | `M-r` |
| Preview candidate | `M-.` |
| Accept typed text | `M-RET` |
| Cancel | `C-g` |

## Keys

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
