# Git commit message

The commit message buffer is its own mode. <code>SPC c g</code> accepts an AI-generated message. Trailers use <code>SPC c a</code>, <code>SPC c s</code>, <code>SPC c r</code>, <code>SPC c t</code>, <code>SPC c p</code>, <code>SPC c o</code>.

<div class="diagram"><p class="diagram-title">Commit message buffer</p><div class="flow"><div class="node accent"><code>SPC c g</code><small>accept AI message</small></div><span class="arrow">→</span><div class="node"><code>Edit subject / body</code></div><span class="arrow">→</span><div class="node"><code>SPC c a</code><small>ack trailer</small></div><span class="arrow">→</span><div class="node"><code>SPC c s</code><small>signoff</small></div></div><p class="flow-caption">SPC c SPC TAB inserts any trailer. SPC m n / SPC m p walk commit messages from history. The commit completes in the parent Magit flow.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Accept AI message | <code>SPC c g</code> | magit-gptcommit |
| Ack | <code>SPC c a</code> | Trailer |
| Signoff | <code>SPC c s</code> | Trailer |
| Test trailer | <code>SPC c t</code> | Trailer |
| Reviewed-by | <code>SPC c r</code> | Trailer |
| CC | <code>SPC c o</code> | Trailer |
| Reported-by | <code>SPC c p</code> | Trailer |
| Insert trailer | <code>SPC c SPC TAB</code> | Generic |
| Previous message | <code>SPC m p</code> / <code>SPC m n</code> | History |

## How to

1. Write message or invoke AI with <code>SPC c g</code>.
2. Add signoff: <code>SPC c s</code>.
3. Insert another trailer: <code>SPC c SPC TAB</code>.
4. Reuse old message header: <code>SPC m p</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC c g</code> | Magit gptcommit commit accept | <span class="emacs-key"><code>C-c C-g</code></span> | `magit-gptcommit-commit-accept` · Commit message buffer |
| <code>SPC c a</code> | Git commit ack | <span class="emacs-key"><code>C-c C-a</code></span> | `git-commit-ack` · Current buffer |
| <code>SPC c s</code> | Git commit signoff | <span class="emacs-key"><code>C-c C-s</code></span> | `git-commit-signoff` · Current buffer |
| <code>SPC c t</code> | Git commit test | <span class="emacs-key"><code>C-c C-t</code></span> | `git-commit-test` · Current buffer |
| <code>SPC c r</code> | Git commit review | <span class="emacs-key"><code>C-c C-r</code></span> | `git-commit-review` · Current buffer |
| <code>SPC c o</code> | Git commit cc | <span class="emacs-key"><code>C-c C-o</code></span> | `git-commit-cc` · Current buffer |
| <code>SPC c p</code> | Git commit reported | <span class="emacs-key"><code>C-c C-p</code></span> | `git-commit-reported` · Current buffer |
| <code>SPC c SPC TAB</code> | Git commit insert trailer | <span class="emacs-key"><code>C-c TAB</code></span> | `git-commit-insert-trailer` · Current buffer |
| <code>SPC m n</code> | Git commit next message | <span class="emacs-key"><code>M-n</code></span> | `git-commit-next-message` · Current buffer |
| <code>SPC m p</code> | Git commit prev message | <span class="emacs-key"><code>M-p</code></span> | `git-commit-prev-message` · Current buffer |
