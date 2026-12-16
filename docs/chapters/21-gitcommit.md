# Git commit message

The commit message buffer is its own mode. `C-c C-g` accepts an AI-generated message. Trailers use `C-c C-a`, `C-c C-s`, `C-c C-r`, `C-c C-t`, `C-c C-p`, `C-c C-o`.

<div class="diagram"><p class="diagram-title">Commit message buffer</p><div class="flow"><div class="node accent"><code>C-c C-g</code><small>accept AI message</small></div><span class="arrow">→</span><div class="node"><code>Edit subject / body</code></div><span class="arrow">→</span><div class="node"><code>C-c C-a</code><small>ack trailer</small></div><span class="arrow">→</span><div class="node"><code>C-c C-s</code><small>signoff</small></div></div><p class="flow-caption">C-c TAB inserts any trailer. M-n / M-p walk commit messages from history. The commit completes in the parent Magit flow.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Accept AI message | `C-c C-g` | magit-gptcommit |
| Ack | `C-c C-a` | Trailer |
| Signoff | `C-c C-s` | Trailer |
| Test trailer | `C-c C-t` | Trailer |
| Reviewed-by | `C-c C-r` | Trailer |
| CC | `C-c C-o` | Trailer |
| Reported-by | `C-c C-p` | Trailer |
| Insert trailer | `C-c TAB` | Generic |
| Previous message | `M-p` / `M-n` | History |

## How to

1. Write message or invoke AI with `C-c C-g`.
2. Add signoff: `C-c C-s`.
3. Insert another trailer: `C-c TAB`.
4. Reuse old message header: `M-p`.

## Reference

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
