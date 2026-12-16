# Config menus (SPC c)

<code>SPC c</code> is the user key space. This config groups it by task: AI, text, Org, roam, keys, reload. Every subkey is global.

<div class="diagram"><p class="diagram-title">SPC c groups</p><div class="branches"><div class="branch"><p class="branch-label">AI</p><div class="node"><code>SPC c SPC A</code><small>chat, agent, commit, model, lookup</small></div></div><div class="branch"><p class="branch-label">text</p><div class="node"><code>SPC c SPC v</code><small>rotate, string styles</small></div></div><div class="branch"><p class="branch-label">Org</p><div class="node"><code>SPC c SPC o</code><small>agenda, capture, switch</small></div><div class="node"><code>SPC c SPC n</code><small>roam</small></div></div><div class="branch"><p class="branch-label">tools</p><div class="node"><code>SPC c SPC K</code><small>key search</small></div><div class="node"><code>SPC c l</code><small>reload</small></div><div class="node"><code>SPC c SPC f</code><small>diagnostics</small></div></div><div class="branch"><p class="branch-label">search and edit</p><div class="node"><code>SPC c SPC r</code><small>ripgrep</small></div><div class="node"><code>SPC c SPC q</code><small>visual replace</small></div><div class="node"><code>SPC c SPC m</code><small>cursors</small></div><div class="node"><code>SPC c SPC w</code><small>windows</small></div></div></div><p class="flow-caption">SPC c SPC A SPC o looks up the symbol online. SPC c SPC A SPC O chooses the lookup provider. SPC c SPC A SPC g writes a commit message.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Find a key in this buffer | <code>SPC c SPC K</code> | Searchable binding list |
| Reload config | <code>SPC c l</code> | After editing dotfiles |
| Diagnostics | <code>SPC c SPC f</code> | Flymake list |
| Ripgrep menu | <code>SPC c SPC s</code> | Extra ripgrep actions |
| Visual replace | <code>SPC c SPC q</code> | vr/query-replace |
| Translate | <code>SPC c SPC g</code> | gt |
| AI commands | <code>SPC c SPC A</code> | Prefix menu |
| Text variants | <code>SPC c SPC v</code> | rotate and inflect |
| Org / roam | <code>SPC c SPC o</code> / <code>SPC c SPC n</code> | Prefix menus |
| Multiple cursors | <code>SPC c SPC m</code> | Hydra |
| Window hydra | <code>SPC c SPC w</code> | ace-window hydra |
| Themes | <code>SPC c SPC T</code> | consult-theme |

## How to

1. Start a chat: <code>SPC c SPC A SPC e</code>.
2. Look up a symbol online: <code>SPC c SPC A SPC o</code>.
3. Change identifier style: <code>SPC c SPC v SPC i SPC s</code> (snake).
4. Find which key does something: <code>SPC c SPC K</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC c SPC K</code> | Config Keys | <span class="emacs-key"><code>C-c K</code></span> | `key-assist` · Key list buffer |
| <code>SPC c l</code> | Config Load | <span class="emacs-key"><code>C-c C-l</code></span> | `reload-init-file` · Current buffer |
| <code>SPC c SPC f</code> | Flymake diagnostics | <span class="emacs-key"><code>C-c f</code></span> | `flymake-show-buffer-diagnostics` · Current buffer |
| <code>SPC c SPC s</code> | Ripgrep menu | <span class="emacs-key"><code>C-c s</code></span> | `rg-menu` · Ripgrep menu |
| <code>SPC c SPC g</code> | Google translate | <span class="emacs-key"><code>C-c g</code></span> | `gt-translate` · Current buffer |
| <code>SPC c SPC m</code> | Multiple cursors | <span class="emacs-key"><code>C-c m</code></span> | `multiple-cursors-hydra/body` · Current buffer |
| <code>SPC c &lt;</code> | Mark all like this | <span class="emacs-key"><code>C-c C-&lt;</code></span> | `mc/mark-all-like-this` · Current buffer |
| <code>SPC c SPC w</code> | Window hydra | <span class="emacs-key"><code>C-c w</code></span> | `ace-window-hydra/body` · Window layout |
| <code>SPC c SPC x</code> | Quickrun execute | <span class="emacs-key"><code>C-c x</code></span> | `quickrun` · Compilation buffer |
| <code>SPC c SPC T</code> | Theme | <span class="emacs-key"><code>C-c T</code></span> | `consult-theme` · Vertico |
| <code>SPC c SPC k</code> | Kill ring | <span class="emacs-key"><code>C-c k</code></span> | `browse-kill-ring` · Current buffer |
| <code>SPC c SPC h</code> | History | <span class="emacs-key"><code>C-c h</code></span> | `consult-history` · Vertico |
| <code>SPC c SPC i</code> | Info search | <span class="emacs-key"><code>C-c i</code></span> | `consult-info` · Vertico |
| <code>SPC c SPC ESC SPC g</code> | Magit file dispatch | <span class="emacs-key"><code>C-c ESC g</code></span> | `magit-file-dispatch` · Magit |
| <code>SPC c SPC ESC SPC x</code> | Consult mode command | <span class="emacs-key"><code>C-c ESC x</code></span> | `consult-mode-command` · Vertico |
| <code>SPC c SPC l SPC o</code> | Link hint open link | <span class="emacs-key"><code>C-c l o</code></span> | `link-hint-open-link` · Current buffer |
| <code>SPC c SPC l SPC c</code> | Link hint copy link | <span class="emacs-key"><code>C-c l c</code></span> | `link-hint-copy-link` · Current buffer |
| <code>SPC c SPC A SPC a</code> | AI agent shell | <span class="emacs-key"><code>C-c A a</code></span> | `agent-shell` · Comint buffer |
| <code>SPC c SPC A SPC A</code> | AI dashboard | <span class="emacs-key"><code>C-c A A</code></span> | `agent-shell-dashboard` · Agent dashboard |
| <code>SPC c SPC A SPC e</code> | AI chat | <span class="emacs-key"><code>C-c A e</code></span> | `ellama-chat` · LLM chat buffer |
| <code>SPC c SPC A SPC g</code> | AI commit message | <span class="emacs-key"><code>C-c A g</code></span> | `magit-gptcommit-generate` · Commit message buffer |
| <code>SPC c SPC A SPC i</code> | AI improve code | <span class="emacs-key"><code>C-c A i</code></span> | `ellama-code-improve` · LLM chat buffer |
| <code>SPC c SPC A SPC k</code> | AI ask here | <span class="emacs-key"><code>C-c A k</code></span> | `ellama-ask-about` · LLM chat buffer |
| <code>SPC c SPC A SPC m</code> | AI model | <span class="emacs-key"><code>C-c A m</code></span> | `ellama-select-model` · LLM chat buffer |
| <code>SPC c SPC A SPC s</code> | AI summarize | <span class="emacs-key"><code>C-c A s</code></span> | `ellama-summarize` · LLM chat buffer |
| <code>SPC c SPC A SPC t</code> | Tabby menu | <span class="emacs-key"><code>C-c A t</code></span> | `tabby-menu` · Tabby menu/completion |
| <code>SPC c SPC v SPC r SPC f</code> | Variant rotate forward | <span class="emacs-key"><code>C-c v r f</code></span> | `rotate-text` · Current buffer |
| <code>SPC c SPC v SPC r SPC b</code> | Variant rotate backward | <span class="emacs-key"><code>C-c v r b</code></span> | `rotate-text-backward` · Current buffer |
| <code>SPC c SPC v SPC i SPC a</code> | Variant camelCase | <span class="emacs-key"><code>C-c v i a</code></span> | `string-inflection-camelcase` · Current buffer |
| <code>SPC c SPC v SPC i SPC l</code> | Variant lowerCamelCase | <span class="emacs-key"><code>C-c v i l</code></span> | `string-inflection-lower-camelcase` · Current buffer |
| <code>SPC c SPC v SPC i SPC s</code> | Variant snake_case | <span class="emacs-key"><code>C-c v i s</code></span> | `string-inflection-underscore` · Current buffer |
| <code>SPC c SPC v SPC i SPC k</code> | Variant kebab-case | <span class="emacs-key"><code>C-c v i k</code></span> | `string-inflection-kebab-case` · Current buffer |
| <code>SPC c SPC v SPC i SPC u</code> | Variant UPPER_CASE | <span class="emacs-key"><code>C-c v i u</code></span> | `string-inflection-upcase` · Current buffer |
| <code>SPC c SPC v SPC i SPC t</code> | Variant Capitalized | <span class="emacs-key"><code>C-c v i t</code></span> | `string-inflection-capitalize` · Current buffer |
| <code>SPC c SPC v SPC i SPC c</code> | Variant cycle style | <span class="emacs-key"><code>C-c v i c</code></span> | `string-inflection-cycle` · Current buffer |
| <code>SPC c SPC o SPC a</code> | Org agenda | <span class="emacs-key"><code>C-c o a</code></span> | `org-agenda` · Agenda buffer |
| <code>SPC c SPC o SPC b</code> | Org buffer switch | <span class="emacs-key"><code>C-c o b</code></span> | `org-switchb` · Org buffer |
| <code>SPC c SPC o SPC x</code> | Org capture | <span class="emacs-key"><code>C-c o x</code></span> | `org-capture` · Org buffer |
| <code>SPC c SPC n SPC f</code> | Roam find | <span class="emacs-key"><code>C-c n f</code></span> | `org-roam-node-find` · Org-roam buffer |
| <code>SPC c SPC n SPC c</code> | Roam capture | <span class="emacs-key"><code>C-c n c</code></span> | `org-roam-capture` · Org-roam buffer |
| <code>SPC c SPC n SPC i</code> | Roam insert link | <span class="emacs-key"><code>C-c n i</code></span> | `org-roam-node-insert` · Org-roam buffer |
| <code>SPC c SPC n SPC g</code> | Roam graph | <span class="emacs-key"><code>C-c n g</code></span> | `org-roam-graph` · Org-roam buffer |
| <code>SPC c SPC n SPC u</code> | Roam UI | <span class="emacs-key"><code>C-c n u</code></span> | `org-roam-ui-mode` · Org-roam buffer |
| <code>SPC c SPC n SPC l</code> | Roam toggle buffer | <span class="emacs-key"><code>C-c n l</code></span> | `org-roam-buffer-toggle` · Org-roam buffer |
| <code>SPC c SPC n SPC j</code> | Roam daily note | <span class="emacs-key"><code>C-c n j</code></span> | `org-roam-dailies-capture-today` · Org-roam buffer |
