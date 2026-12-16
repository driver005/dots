# Meow motion state

Motion state moves without selecting. Special buffers such as Dired use it so line navigation never makes a selection. Normal state is for editing.

<div class="diagram"><p class="diagram-title">Dired motions</p><div class="flow"><div class="node"><code>h</code><small>meow-left</small></div><div class="node"><code>j</code><small>next line</small></div><div class="node"><code>k</code><small>prev line</small></div><div class="node accent"><code>l</code><small>open file/folder</small></div><span class="arrow">→</span><div class="node"><code>SPC x j</code><small>Dired from file</small></div></div><p class="flow-caption">In Dired, j/k move lines, l opens, h moves left. ^ goes up. Use normal state when you need selections.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Next / previous line | `j` / `k` | Motion state |
| Open folder or file | `l` in Dired | Replaces redisplay binding |
| Up directory | `^` in Dired | Dired-specific |
| Move left | `h` | Meow motion |
| Select text | Switch to normal | Motion does not select |
| Open keypad | `SPC` | Works in motion |

## How to

1. In Dired: `j`/`k` move lines.
2. Press `l` on a folder to enter it; on a file to open it.
3. Go up: `^`.
4. Use `h` for left motion.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>j</code> | Meow next | <span class="emacs-key"><code>j</code></span> | `meow-next` · Selection/state |
| <code>k</code> | Meow prev | <span class="emacs-key"><code>k</code></span> | `meow-prev` · Selection/state |
| <code>SPC</code> | Meow keypad | <span class="emacs-key"><code>SPC</code></span> | `meow-keypad` · Keypad |
