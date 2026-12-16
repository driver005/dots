window.BOOK_QUIZZES = {
  start: [
    { q: "Open the file prompt with Vertico.", options: ["C-x C-f", "C-x d", "C-x C-j", "M-g ."], answer: 0 },
    { q: "In the find-file prompt, which key accepts a highlighted folder and exits (folder opens Dired)?", options: ["RET", "C-j", "TAB", "C-g"], answer: 1 },
    { q: "List symbols in the current file.", options: ["M-g .", "M-g i", "M-?", "M-s l"], answer: 1 },
    { q: "Open the Meow keypad for allowing modifier-free chords.", options: ["SPC", "ESC", "C-x", "g"], answer: 0 }
  ],
  files: [
    { q: "Open Dired at the folder of the file you are editing.", options: ["C-x C-j", "C-x C-r", "C-x b", "C-x C-c"], answer: 0 },
    { q: "Find a file limited to the current project.", options: ["C-x C-f", "C-x p f", "C-x d", "C-x b"], answer: 1 },
    { q: "Prompt to save several buffers.", options: ["C-x C-s", "C-x s", "C-x C-w", "C-x C-q"], answer: 1 },
    { q: "Open a recently visited file.", options: ["C-x C-r", "C-x C-f", "C-x b", "C-x i"], answer: 0 }
  ],
  editing: [
    { q: "Delete the selection without putting it in the kill ring.", options: ["s", "S", "y", "p"], answer: 1 },
    { q: "Open the visual undo tree.", options: ["u", "C-/", "C-x u", "C-M-_"], answer: 2 },
    { q: "Comment or uncomment the current line.", options: ["C-x C-;", "M-;", "C-x TAB", "C-w"], answer: 0 },
    { q: "Redo after an undo.", options: ["C-M-_", "C-/", "C-x u", "C-x z"], answer: 0 }
  ],
  moving: [
    { q: "Jump to a line number through a prompt.", options: ["M-g g", "M-g i", "M-<", "C-l"], answer: 0 },
    { q: "Mark the current paragraph in Emacs mark style.", options: ["M-h", "M-@", "C-x h", "C-x C-x"], answer: 0 },
    { q: "Mark the whole buffer.", options: ["C-x h", "M-h", "C-x C-x", "C-SPC"], answer: 0 },
    { q: "Exchange point and mark.", options: ["C-x C-x", "C-x C-e", "M-@", "C-x TAB"], answer: 0 }
  ],
  search: [
    { q: "Search forward in this buffer with live preview.", options: ["C-r", "M-s l", "C-c r", "M-%"], answer: 1 },
    { q: "Replace with visual regexp feedback.", options: ["M-%", "C-M-%", "C-c q", "C-x p r"], answer: 2 },
    { q: "Open the match list (Occur) for this buffer.", options: ["M-s o", "M-s l", "M-s .", "M-%"], answer: 0 },
    { q: "Replace regexp across the whole project.", options: ["C-x p g", "C-x p r", "C-c r", "C-c q"], answer: 1 }
  ],
  lookup: [
    { q: "Jump to the definition at point.", options: ["M-g .", "M-.", "M-?", "M-g i"], answer: 0 },
    { q: "List references to the symbol at point.", options: ["M-?", "M-g .", "M-,", "M-."], answer: 0 },
    { q: "Return after an xref jump.", options: ["M-,", "C-M-,", "M-.", "M-g p"], answer: 0 },
    { q: "Show the file outline through Vertico.", options: ["M-g o", "M-g i", "M-?", "C-x p f"], answer: 0 }
  ],
  windows: [
    { q: "Jump to another window by typing its ace-window label.", options: ["C-x o", "C-x O", "C-x 4 f", "C-x w -"], answer: 0 },
    { q: "Split the frame root to the right, even with side windows.", options: ["C-x 3", "C-x w 3", "C-x 5 2", "C-x 1"], answer: 1 },
    { q: "Keep only the current window.", options: ["C-x 0", "C-x 1", "C-x 2", "C-x w q"], answer: 1 },
    { q: "Open a file in another window.", options: ["C-x 4 f", "C-x 5 2", "C-x t 2", "C-x 3"], answer: 0 }
  ],
  projects: [
    { q: "Switch to another project root.", options: ["C-x p p", "C-x p f", "C-x g", "C-x v d"], answer: 0 },
    { q: "Run the project compile command.", options: ["C-x p c", "C-x p e", "C-x p k", "C-x p r"], answer: 0 },
    { q: "Open Magit status.", options: ["C-x g", "C-x v v", "C-x p p", "C-x d"], answer: 0 },
    { q: "Open a project shell.", options: ["C-x p e", "C-x p s", "C-x p c", "C-x p b"], answer: 1 }
  ],
  help: [
    { q: "Ask what a key sequence does.", options: ["C-h k", "C-h f", "C-h v", "C-h o"], answer: 0 },
    { q: "Search commands by name (apropos).", options: ["C-h a", "C-h w", "C-h l", "C-h m"], answer: 0 },
    { q: "Open the searchable keybinding list for this buffer.", options: ["C-h b", "C-c K", "C-h k", "C-h e"], answer: 1 },
    { q: "Start the built-in Emacs tutorial.", options: ["C-h t", "C-h i", "C-h r", "C-h ?"], answer: 0 }
  ],
  menus: [
    { q: "Reload the Emacs configuration.", options: ["C-c C-l", "C-c K", "C-c q", "C-c f"], answer: 0 },
    { q: "Look up the symbol at point online.", options: ["C-c A o", "C-c A O", "C-c A g", "C-c A e"], answer: 0 },
    { q: "Convert identifier to snake_case.", options: ["C-c v i s", "C-c v r f", "C-c v i k", "C-c v i c"], answer: 0 },
    { q: "Show Flymake diagnostics for this buffer.", options: ["C-c f", "C-c K", "C-c s", "C-c T"], answer: 0 }
  ],
  macros: [
    { q: "Save the current point in a register for returning in this buffer.", options: ["C-x r SPC", "C-x r j", "C-x r s", "C-x r m"], answer: 0 },
    { q: "Stop recording a keyboard macro.", options: ["C-x )", "C-x (", "C-x e", "C-x C-k b"], answer: 0 },
    { q: "Jump to a bookmarked file.", options: ["C-x r b", "C-x r j", "C-x r m", "C-x r i"], answer: 0 },
    { q: "Bind the last macro to a key.", options: ["C-x C-k b", "C-x C-k n", "C-x e", "C-x q"], answer: 0 }
  ],
  misc: [
    { q: "Run any command by name.", options: ["M-x", "M-:", "M-!", "M-&"], answer: 0 },
    { q: "Evaluate a Lisp expression in the minibuffer.", options: ["M-:", "C-x C-e", "M-x", "M-!"], answer: 0 },
    { q: "Run a shell command asynchronously.", options: ["M-!", "M-&", "M-$", "M-="], answer: 1 },
    { q: "Repeat the last command.", options: ["C-x z", "C-x e", "C-x ESC ESC", "C-x u"], answer: 0 }
  ],
  minibuffer: [
    { q: "Enter a highlighted folder without leaving the prompt.", options: ["RET", "C-j", "TAB", "M-RET"], answer: 0 },
    { q: "Accept a highlighted folder and exit the prompt (opens Dired).", options: ["RET", "C-j", "TAB", "C-g"], answer: 1 },
    { q: "Search the prompt history.", options: ["M-r", "M-n", "C-r", "C-x <up>"], answer: 0 },
    { q: "Accept what you typed instead of the highlighted candidate.", options: ["M-RET", "RET", "C-j", "TAB"], answer: 0 }
  ],
  "meow-normal": [
    { q: "Delete the selection without changing the kill ring.", options: ["s", "S", "y", "p"], answer: 1 },
    { q: "Copy the selection to the kill ring without deleting it.", options: ["s", "S", "y", "p"], answer: 2 },
    { q: "Open the modifier-free keypad.", options: ["SPC", "C-x", "ESC", "g"], answer: 0 },
    { q: "Cancel the current selection.", options: ["g", "q", "ESC", "z"], answer: 0 }
  ],
  "meow-motion": [
    { q: "In Dired, enter the folder or open the file on this line.", options: ["l", "h", "j", "k"], answer: 0 },
    { q: "In Dired, go up one directory.", options: ["^", "h", "k", "q"], answer: 0 },
    { q: "In motion state, what does j do in Dired?", options: ["Next line", "Mark file", "Delete file", "Open file"], answer: 0 },
    { q: "In motion state, which key moves left?", options: ["h", "l", "j", "k"], answer: 0 }
  ],
  org: [
    { q: "Create a new heading at the same level.", options: ["M-RET", "C-c C-t", "C-c C-s", "TAB"], answer: 0 },
    { q: "Schedule the current headline.", options: ["C-c C-s", "C-c C-d", "C-c C-q", "C-c C-w"], answer: 0 },
    { q: "Edit the source block at point in its own buffer.", options: ["C-c '", "C-c C-v t", "C-c C-e", "C-c C-l"], answer: 0 },
    { q: "Tangle code blocks in the file.", options: ["C-c C-v t", "C-c C-v e", "C-c C-e", "C-c C-c"], answer: 0 }
  ],
  agenda: [
    { q: "Jump to today in the agenda.", options: [".", "j", "d", "w"], answer: 0 },
    { q: "Reschedule the entry at point.", options: ["C-c C-s", "C-c C-d", "t", ":"], answer: 0 },
    { q: "Mark the current entry for a bulk action.", options: ["m", "B", "u", "%"], answer: 0 },
    { q: "Open the agenda from anywhere.", options: ["C-c o a", "C-c C-t", "C-c C-s", "C-c C-w"], answer: 0 }
  ],
  dired: [
    { q: "In Dired, enter the folder on this line (override redisplay).", options: ["l", "h", "^", "q"], answer: 0 },
    { q: "Mark files matching a regexp.", options: ["% m", "m", "t", "u"], answer: 0 },
    { q: "Rename files in place with wdired.", options: ["C-c C-p", "R", "C-c C-r", "C-x C-q"], answer: 0 },
    { q: "Find and replace regexp in marked files.", options: ["A", "Q", "% m", "C-c C-r"], answer: 1 }
  ],
  magit: [
    { q: "Stage all modified tracked files.", options: ["S", "s", "U", "u"], answer: 0 },
    { q: "Create a commit.", options: ["c", "C", "d", "P"], answer: 0 },
    { q: "Push to the remote.", options: ["P", "F", "f", "B"], answer: 0 },
    { q: "Show the full Magit action menu.", options: ["h", "c", "s", "q"], answer: 0 }
  ],
  markdown: [
    { q: "Insert bold markup.", options: ["C-c C-s b", "C-c C-s i", "C-c C-c p", "C-c C-c e"], answer: 0 },
    { q: "Preview the Markdown file in the browser.", options: ["C-c C-c p", "C-c C-c e", "C-c C-c l", "C-c C-o"], answer: 0 },
    { q: "Edit the code block at point.", options: ["C-c '", "C-c C-s C", "C-c C-c e", "C-c C-x TAB"], answer: 0 },
    { q: "Export the document.", options: ["C-c C-c e", "C-c C-c p", "C-c C-c l", "C-c C-o"], answer: 0 }
  ],
  elisp: [
    { q: "Evaluate the defun at point.", options: ["M-C-x", "C-c C-e", "C-x C-e", "M-:"], answer: 0 },
    { q: "Byte-compile the current buffer.", options: ["C-c C-b", "C-c C-f", "C-c C-d", "C-c C-e"], answer: 0 },
    { q: "Open Helpful docs for the symbol at point.", options: ["C-c C-d", "C-h k", "C-c C-e", "C-c e"], answer: 0 },
    { q: "Evaluate the sexp before point.", options: ["C-x C-e", "M-:", "M-C-x", "C-c C-e"], answer: 0 }
  ],
  gitcommit: [
    { q: "Accept the AI-generated commit message.", options: ["C-c C-g", "C-c C-a", "C-c C-s", "C-c C-t"], answer: 0 },
    { q: "Insert a Signed-off-by trailer.", options: ["C-c C-s", "C-c C-a", "C-c C-r", "C-c C-t"], answer: 0 },
    { q: "Insert an Acked-by trailer.", options: ["C-c C-a", "C-c C-s", "C-c C-r", "C-c C-p"], answer: 0 },
    { q: "Walk back to an older commit message from history.", options: ["M-p", "M-n", "C-c C-p", "C-c TAB"], answer: 0 }
  ],
  "help-buffers": [
    { q: "Follow the link at point in a help buffer.", options: ["RET", "TAB", "l", "s"], answer: 0 },
    { q: "Go back in the help history.", options: ["l", "RET", "s", "c"], answer: 0 },
    { q: "View the source of the symbol described.", options: ["s", "c", "i", "r"], answer: 0 },
    { q: "Customize the variable or symbol at point.", options: ["c", "s", "i", "q"], answer: 0 }
  ],
  info: [
    { q: "Follow the node link under point.", options: ["RET", "n", "p", "m"], answer: 0 },
    { q: "Search the manual index.", options: ["i", "s", "g", "m"], answer: 0 },
    { q: "Go up to the parent node.", options: ["u", "n", "p", "l"], answer: 0 },
    { q: "Go back in Info history.", options: ["l", "r", "u", "q"], answer: 0 }
  ],
  comint: [
    { q: "Interrupt the running subjob.", options: ["C-c C-c", "C-c C-z", "C-c C-o", "C-c C-u"], answer: 0 },
    { q: "Delete accumulated output in the shell buffer.", options: ["C-c C-o", "C-c C-c", "C-c C-r", "C-c C-e"], answer: 0 },
    { q: "Recall the previous command from input history.", options: ["M-p", "M-n", "C-c .", "C-c TAB"], answer: 0 },
    { q: "Send EOF to the process.", options: ["C-c C-d", "C-c C-c", "C-c C-z", "C-c C-u"], answer: 0 }
  ]
};
