# Minibuffer (Vertico)

Every prompt is a minibuffer with Vertico candidates. `RET` enters folders or accepts files. `C-j` accepts the current candidate and exits; if it is a folder, find-file opens Dired.

<div class="diagram"><p class="diagram-title">Inside a find-file prompt</p><div class="branches"><div class="branch"><p class="branch-label">folder highlighted</p><div class="node"><code>RET</code><small>enter folder</small></div><div class="node"><code>C-j</code><small>accept → Dired</small></div></div><div class="branch"><p class="branch-label">file highlighted</p><div class="node"><code>RET</code><small>accept file</small></div><div class="node"><code>C-j</code><small>accept candidate</small></div></div><div class="branch"><p class="branch-label">candidate list</p><div class="node"><code>C-n / C-p</code><small>move down / up</small></div><div class="node"><code>TAB</code><small>insert candidate</small></div></div><div class="branch"><p class="branch-label">old prompt</p><div class="node"><code>SPC m n / SPC m p</code><small>previous / next</small></div><div class="node"><code>SPC m r</code><small>search history</small></div></div></div><p class="flow-caption">C-g cancels. SPC m RET accepts what you typed instead of the candidate. DEL removes a char, SPC m DEL removes a path element.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Enter folder / accept file | `RET` | vertico-directory-enter |
| Accept candidate and exit | `C-j` | Folder becomes Dired |
| Insert candidate into prompt | `TAB` | Keep editing |
| Move candidates | `C-n` / `C-p` | Also arrows |
| Previous prompts | <code>SPC m n</code> / <code>SPC m p</code> | History |
| Search prompt history | <code>SPC m r</code> | consult-history |
| Preview candidate | <code>SPC m .</code> | Embark preview |
| Accept typed text | <code>SPC m RET</code> | Ignore candidate |
| Complete earlier input | <code>SPC x SPC &lt;up&gt;</code> / <code>SPC x SPC &lt;down&gt;</code> | History / defaults |
| Cancel prompt | `C-g` | Leave without changes |

## How to

1. Open file: <code>SPC x f</code>, type part of path; `RET` opens file or enters folder.
2. Open folder in Dired instead: `C-j` on highlighted folder.
3. Reuse an old prompt: <code>SPC m p</code> or <code>SPC m r</code> search history.
4. Cancel: `C-g`.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>RET</code> | Vertico directory enter | <span class="emacs-key"><code>RET</code></span> | `vertico-directory-enter` · Enter folder / accept file |
| <code>C-j</code> | Vertico exit | <span class="emacs-key"><code>C-j</code></span> | `vertico-exit` · Accept candidate; folder → Dired |
| <code>TAB</code> | Vertico insert | <span class="emacs-key"><code>TAB</code></span> | `vertico-insert` · Insert candidate into prompt |
| <code>C-n / C-p</code> | Vertico next vertico previous | <span class="emacs-key"><code>C-n / C-p</code></span> | `vertico-next / vertico-previous` · Next / previous candidate |
| <code>C-v / SPC m v</code> | Vertico scroll up vertico scroll down | <span class="emacs-key"><code>C-v / M-v</code></span> | `vertico-scroll-up / vertico-scroll-down` · Scroll candidates |
| <code>SPC m n / SPC m p</code> | Next history element previous history element | <span class="emacs-key"><code>M-n / M-p</code></span> | `next-history-element / previous-history-element` · Prompt history |
| <code>SPC m r / SPC m s</code> | Consult history | <span class="emacs-key"><code>M-r / M-s</code></span> | `consult-history` · Search prompt history |
| <code>SPC m .</code> | Meta dot action | <span class="emacs-key"><code>M-.</code></span> | `my/embark-preview` · Preview candidate |
| <code>DEL</code> | Vertico directory delete char | <span class="emacs-key"><code>DEL</code></span> | `vertico-directory-delete-char` · Delete character |
| <code>SPC m DEL</code> | Vertico directory delete word | <span class="emacs-key"><code>M-DEL</code></span> | `vertico-directory-delete-word` · Delete path element |
| <code>SPC m RET</code> | Vertico exit input | <span class="emacs-key"><code>M-RET</code></span> | `vertico-exit-input` · Accept typed input, not candidate |
| <code>SPC x SPC &lt;up&gt; / SPC x SPC &lt;down&gt;</code> | Minibuffer complete history defaults | <span class="emacs-key"><code>C-x &lt;up&gt; / C-x &lt;down&gt;</code></span> | `minibuffer-complete-history / defaults` · Fill from earlier input |
| <code>C-g</code> | Minibuffer keyboard quit | <span class="emacs-key"><code>C-g</code></span> | `minibuffer-keyboard-quit` · Abort |
| <code>C-w / C-y</code> | Kill region yank | <span class="emacs-key"><code>C-w / C-y</code></span> | `kill-region / yank` · Edit prompt text |
| <code>SPC / ?</code> | Self insert command | <span class="emacs-key"><code>SPC / ?</code></span> | `self-insert-command` · Literal space / question mark |
| <code>SPC m &lt;</code> | Buffer top | <span class="emacs-key"><code>M-&lt;</code></span> | `minibuffer-beginning-of-buffer` · Start of prompt |
