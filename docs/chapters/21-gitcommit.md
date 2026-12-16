# Git commit message

Write the commit message inside Magit.

| Want | Use |
| --- | --- |
| Accept AI message | `C-c C-g` |
| Ack trailer | `C-c C-a` |
| Signoff | `C-c C-s` |
| Reviewed-by | `C-c C-r` |
| Test / reported / CC | `C-c C-t` / `C-c C-p` / `C-c C-o` |
| Insert trailer | `C-c TAB` |
| Previous message | `M-p` / `M-n` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `C-c C-g` | `magit-gptcommit-commit-accept` | Commit message buffer |
| `C-c C-a` | `git-commit-ack` | Current buffer |
| `C-c C-s` | `git-commit-signoff` | Current buffer |
| `C-c C-t` | `git-commit-test` | Current buffer |
| `C-c C-r` | `git-commit-review` | Current buffer |
| `C-c C-o` | `git-commit-cc` | Current buffer |
| `C-c C-p` | `git-commit-reported` | Current buffer |
| `C-c TAB` | `git-commit-insert-trailer` | Current buffer |
| `M-n` | `git-commit-next-message` | Current buffer |
| `M-p` | `git-commit-prev-message` | Current buffer |
