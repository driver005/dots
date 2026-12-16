window.BOOK_QUIZZES = {
  "start": [
    {
      "q": "Open the file prompt with Vertico.",
      "options": [
        "SPC x f",
        "SPC x SPC d",
        "SPC x j",
        "SPC m g SPC ."
      ],
      "answer": 0
    },
    {
      "q": "In the find-file prompt, which key accepts a highlighted folder and exits (folder opens Dired)?",
      "options": [
        "RET",
        "C-j",
        "TAB",
        "C-g"
      ],
      "answer": 1
    },
    {
      "q": "List symbols in the current file.",
      "options": [
        "SPC m g SPC .",
        "SPC m g SPC i",
        "SPC m ?",
        "SPC m s SPC l"
      ],
      "answer": 1
    },
    {
      "q": "Open the Meow keypad for allowing modifier-free chords.",
      "options": [
        "SPC",
        "ESC",
        "SPC x",
        "g"
      ],
      "answer": 0
    }
  ],
  "files": [
    {
      "q": "Open Dired at the folder of the file you are editing.",
      "options": [
        "SPC x j",
        "SPC x r",
        "SPC x SPC b",
        "SPC x c"
      ],
      "answer": 0
    },
    {
      "q": "Find a file limited to the current project.",
      "options": [
        "SPC x f",
        "SPC x SPC p SPC f",
        "SPC x SPC d",
        "SPC x SPC b"
      ],
      "answer": 1
    },
    {
      "q": "Prompt to save several buffers.",
      "options": [
        "SPC x s",
        "SPC x SPC s",
        "SPC x w",
        "SPC x q"
      ],
      "answer": 1
    },
    {
      "q": "Open a recently visited file.",
      "options": [
        "SPC x r",
        "SPC x f",
        "SPC x SPC b",
        "SPC x SPC i"
      ],
      "answer": 0
    }
  ],
  "editing": [
    {
      "q": "Delete the selection without putting it in the kill ring.",
      "options": [
        "s",
        "S",
        "y",
        "p"
      ],
      "answer": 1
    },
    {
      "q": "Open the visual undo tree.",
      "options": [
        "u",
        "C-/",
        "SPC x SPC u",
        "SPC g _"
      ],
      "answer": 2
    },
    {
      "q": "Comment or uncomment the current line.",
      "options": [
        "SPC x ;",
        "SPC m ;",
        "SPC x SPC TAB",
        "C-w"
      ],
      "answer": 0
    },
    {
      "q": "Redo after an undo.",
      "options": [
        "SPC g _",
        "C-/",
        "SPC x SPC u",
        "SPC x SPC z"
      ],
      "answer": 0
    }
  ],
  "moving": [
    {
      "q": "Jump to a line number through a prompt.",
      "options": [
        "SPC m g SPC g",
        "SPC m g SPC i",
        "SPC m <",
        "C-l"
      ],
      "answer": 0
    },
    {
      "q": "Mark the current paragraph in Emacs mark style.",
      "options": [
        "SPC m h",
        "SPC m @",
        "SPC x SPC h",
        "SPC x x"
      ],
      "answer": 0
    },
    {
      "q": "Mark the whole buffer.",
      "options": [
        "SPC x SPC h",
        "SPC m h",
        "SPC x x",
        "C-SPC"
      ],
      "answer": 0
    },
    {
      "q": "Exchange point and mark.",
      "options": [
        "SPC x x",
        "SPC x e",
        "SPC m @",
        "SPC x SPC TAB"
      ],
      "answer": 0
    }
  ],
  "search": [
    {
      "q": "Search forward in this buffer with live preview.",
      "options": [
        "C-r",
        "SPC m s SPC l",
        "SPC c SPC r",
        "SPC m %"
      ],
      "answer": 1
    },
    {
      "q": "Replace with visual regexp feedback.",
      "options": [
        "SPC m %",
        "SPC g %",
        "SPC c SPC q",
        "SPC x SPC p SPC r"
      ],
      "answer": 2
    },
    {
      "q": "Open the match list (Occur) for this buffer.",
      "options": [
        "SPC m s SPC o",
        "SPC m s SPC l",
        "SPC m s SPC .",
        "SPC m %"
      ],
      "answer": 0
    },
    {
      "q": "Replace regexp across the whole project.",
      "options": [
        "SPC x SPC p SPC g",
        "SPC x SPC p SPC r",
        "SPC c SPC r",
        "SPC c SPC q"
      ],
      "answer": 1
    }
  ],
  "lookup": [
    {
      "q": "Jump to the definition at point.",
      "options": [
        "SPC m g SPC .",
        "SPC m .",
        "SPC m ?",
        "SPC m g SPC i"
      ],
      "answer": 0
    },
    {
      "q": "List references to the symbol at point.",
      "options": [
        "SPC m ?",
        "SPC m g SPC .",
        "SPC m ,",
        "SPC m ."
      ],
      "answer": 0
    },
    {
      "q": "Return after an xref jump.",
      "options": [
        "SPC m ,",
        "SPC g ,",
        "SPC m .",
        "SPC m g SPC p"
      ],
      "answer": 0
    },
    {
      "q": "Show the file outline through Vertico.",
      "options": [
        "SPC m g SPC o",
        "SPC m g SPC i",
        "SPC m ?",
        "SPC x SPC p SPC f"
      ],
      "answer": 0
    }
  ],
  "windows": [
    {
      "q": "Jump to another window by typing its ace-window label.",
      "options": [
        "SPC x SPC o",
        "SPC x SPC O",
        "SPC x SPC 4 SPC f",
        "SPC x SPC w SPC -"
      ],
      "answer": 0
    },
    {
      "q": "Split the frame root to the right, even with side windows.",
      "options": [
        "SPC x SPC 3",
        "SPC x SPC w SPC 3",
        "SPC x SPC 5 SPC 2",
        "SPC x SPC 1"
      ],
      "answer": 1
    },
    {
      "q": "Keep only the current window.",
      "options": [
        "SPC x SPC 0",
        "SPC x SPC 1",
        "SPC x SPC 2",
        "SPC x SPC w SPC q"
      ],
      "answer": 1
    },
    {
      "q": "Open a file in another window.",
      "options": [
        "SPC x SPC 4 SPC f",
        "SPC x SPC 5 SPC 2",
        "SPC x SPC t SPC 2",
        "SPC x SPC 3"
      ],
      "answer": 0
    }
  ],
  "projects": [
    {
      "q": "Switch to another project root.",
      "options": [
        "SPC x SPC p SPC p",
        "SPC x SPC p SPC f",
        "SPC x SPC g",
        "SPC x SPC v SPC d"
      ],
      "answer": 0
    },
    {
      "q": "Run the project compile command.",
      "options": [
        "SPC x SPC p SPC c",
        "SPC x SPC p SPC e",
        "SPC x SPC p SPC k",
        "SPC x SPC p SPC r"
      ],
      "answer": 0
    },
    {
      "q": "Open Magit status.",
      "options": [
        "SPC x SPC g",
        "SPC x SPC v SPC v",
        "SPC x SPC p SPC p",
        "SPC x SPC d"
      ],
      "answer": 0
    },
    {
      "q": "Open a project shell.",
      "options": [
        "SPC x SPC p SPC e",
        "SPC x SPC p SPC s",
        "SPC x SPC p SPC c",
        "SPC x SPC p SPC b"
      ],
      "answer": 1
    }
  ],
  "help": [
    {
      "q": "Ask what a key sequence does.",
      "options": [
        "SPC h SPC k",
        "SPC h SPC f",
        "SPC h SPC v",
        "SPC h SPC o"
      ],
      "answer": 0
    },
    {
      "q": "Search commands by name (apropos).",
      "options": [
        "SPC h SPC a",
        "SPC h SPC w",
        "SPC h SPC l",
        "SPC h SPC m"
      ],
      "answer": 0
    },
    {
      "q": "Open the searchable keybinding list for this buffer.",
      "options": [
        "SPC h SPC b",
        "SPC c SPC K",
        "SPC h SPC k",
        "SPC h SPC e"
      ],
      "answer": 1
    },
    {
      "q": "Start the built-in Emacs tutorial.",
      "options": [
        "SPC h SPC t",
        "SPC h SPC i",
        "SPC h SPC r",
        "SPC h SPC ?"
      ],
      "answer": 0
    }
  ],
  "menus": [
    {
      "q": "Reload the Emacs configuration.",
      "options": [
        "SPC c l",
        "SPC c SPC K",
        "SPC c SPC q",
        "SPC c SPC f"
      ],
      "answer": 0
    },
    {
      "q": "Look up the symbol at point online.",
      "options": [
        "SPC c SPC A SPC o",
        "SPC c SPC A SPC O",
        "SPC c SPC A SPC g",
        "SPC c SPC A SPC e"
      ],
      "answer": 0
    },
    {
      "q": "Convert identifier to snake_case.",
      "options": [
        "SPC c SPC v SPC i SPC s",
        "SPC c SPC v SPC r SPC f",
        "SPC c SPC v SPC i SPC k",
        "SPC c SPC v SPC i SPC c"
      ],
      "answer": 0
    },
    {
      "q": "Show Flymake diagnostics for this buffer.",
      "options": [
        "SPC c SPC f",
        "SPC c SPC K",
        "SPC c SPC s",
        "SPC c SPC T"
      ],
      "answer": 0
    }
  ],
  "macros": [
    {
      "q": "Save the current point in a register for returning in this buffer.",
      "options": [
        "SPC x SPC r SPC SPC",
        "SPC x SPC r SPC j",
        "SPC x SPC r SPC s",
        "SPC x SPC r SPC m"
      ],
      "answer": 0
    },
    {
      "q": "Stop recording a keyboard macro.",
      "options": [
        "SPC x SPC )",
        "SPC x SPC (",
        "SPC x SPC e",
        "SPC x k SPC b"
      ],
      "answer": 0
    },
    {
      "q": "Jump to a bookmarked file.",
      "options": [
        "SPC x SPC r SPC b",
        "SPC x SPC r SPC j",
        "SPC x SPC r SPC m",
        "SPC x SPC r SPC i"
      ],
      "answer": 0
    },
    {
      "q": "Bind the last macro to a key.",
      "options": [
        "SPC x k SPC b",
        "SPC x k SPC n",
        "SPC x SPC e",
        "SPC x SPC q"
      ],
      "answer": 0
    }
  ],
  "misc": [
    {
      "q": "Run any command by name.",
      "options": [
        "SPC m x",
        "SPC m :",
        "SPC m !",
        "SPC m &"
      ],
      "answer": 0
    },
    {
      "q": "Evaluate a Lisp expression in the minibuffer.",
      "options": [
        "SPC m :",
        "SPC x e",
        "SPC m x",
        "SPC m !"
      ],
      "answer": 0
    },
    {
      "q": "Run a shell command asynchronously.",
      "options": [
        "SPC m !",
        "SPC m &",
        "SPC m $",
        "SPC m ="
      ],
      "answer": 1
    },
    {
      "q": "Repeat the last command.",
      "options": [
        "SPC x SPC z",
        "SPC x SPC e",
        "SPC x SPC ESC SPC ESC",
        "SPC x SPC u"
      ],
      "answer": 0
    }
  ],
  "minibuffer": [
    {
      "q": "Enter a highlighted folder without leaving the prompt.",
      "options": [
        "RET",
        "C-j",
        "TAB",
        "SPC m RET"
      ],
      "answer": 0
    },
    {
      "q": "Accept a highlighted folder and exit the prompt (opens Dired).",
      "options": [
        "RET",
        "C-j",
        "TAB",
        "C-g"
      ],
      "answer": 1
    },
    {
      "q": "Search the prompt history.",
      "options": [
        "SPC m r",
        "SPC m n",
        "C-r",
        "SPC x SPC <up>"
      ],
      "answer": 0
    },
    {
      "q": "Accept what you typed instead of the highlighted candidate.",
      "options": [
        "SPC m RET",
        "RET",
        "C-j",
        "TAB"
      ],
      "answer": 0
    }
  ],
  "meow-normal": [
    {
      "q": "Delete the selection without changing the kill ring.",
      "options": [
        "s",
        "S",
        "y",
        "p"
      ],
      "answer": 1
    },
    {
      "q": "Copy the selection to the kill ring without deleting it.",
      "options": [
        "s",
        "S",
        "y",
        "p"
      ],
      "answer": 2
    },
    {
      "q": "Open the modifier-free keypad.",
      "options": [
        "SPC",
        "SPC x",
        "ESC",
        "g"
      ],
      "answer": 0
    },
    {
      "q": "Cancel the current selection.",
      "options": [
        "g",
        "q",
        "ESC",
        "z"
      ],
      "answer": 0
    }
  ],
  "meow-motion": [
    {
      "q": "In Dired, enter the folder or open the file on this line.",
      "options": [
        "l",
        "h",
        "j",
        "k"
      ],
      "answer": 0
    },
    {
      "q": "In Dired, go up one directory.",
      "options": [
        "^",
        "h",
        "k",
        "q"
      ],
      "answer": 0
    },
    {
      "q": "In motion state, what does j do in Dired?",
      "options": [
        "Next line",
        "Mark file",
        "Delete file",
        "Open file"
      ],
      "answer": 0
    },
    {
      "q": "In motion state, which key moves left?",
      "options": [
        "h",
        "l",
        "j",
        "k"
      ],
      "answer": 0
    }
  ],
  "org": [
    {
      "q": "Create a new heading at the same level.",
      "options": [
        "SPC m RET",
        "SPC c t",
        "SPC c s",
        "TAB"
      ],
      "answer": 0
    },
    {
      "q": "Schedule the current headline.",
      "options": [
        "SPC c s",
        "SPC c d",
        "SPC c q",
        "SPC c w"
      ],
      "answer": 0
    },
    {
      "q": "Edit the source block at point in its own buffer.",
      "options": [
        "SPC c SPC '",
        "SPC c v SPC t",
        "SPC c e",
        "SPC c l"
      ],
      "answer": 0
    },
    {
      "q": "Tangle code blocks in the file.",
      "options": [
        "SPC c v SPC t",
        "SPC c v SPC e",
        "SPC c e",
        "SPC c c"
      ],
      "answer": 0
    }
  ],
  "agenda": [
    {
      "q": "Jump to today in the agenda.",
      "options": [
        ".",
        "j",
        "d",
        "w"
      ],
      "answer": 0
    },
    {
      "q": "Reschedule the entry at point.",
      "options": [
        "SPC c s",
        "SPC c d",
        "t",
        ":"
      ],
      "answer": 0
    },
    {
      "q": "Mark the current entry for a bulk action.",
      "options": [
        "m",
        "B",
        "u",
        "%"
      ],
      "answer": 0
    },
    {
      "q": "Open the agenda from anywhere.",
      "options": [
        "SPC c SPC o SPC a",
        "SPC c t",
        "SPC c s",
        "SPC c w"
      ],
      "answer": 0
    }
  ],
  "dired": [
    {
      "q": "In Dired, enter the folder on this line (override redisplay).",
      "options": [
        "l",
        "h",
        "^",
        "q"
      ],
      "answer": 0
    },
    {
      "q": "Mark files matching a regexp.",
      "options": [
        "% m",
        "m",
        "t",
        "u"
      ],
      "answer": 0
    },
    {
      "q": "Rename files in place with wdired.",
      "options": [
        "SPC c p",
        "R",
        "SPC c r",
        "SPC x q"
      ],
      "answer": 0
    },
    {
      "q": "Find and replace regexp in marked files.",
      "options": [
        "A",
        "Q",
        "% m",
        "SPC c r"
      ],
      "answer": 1
    }
  ],
  "magit": [
    {
      "q": "Stage all modified tracked files.",
      "options": [
        "S",
        "s",
        "U",
        "u"
      ],
      "answer": 0
    },
    {
      "q": "Create a commit.",
      "options": [
        "c",
        "C",
        "d",
        "P"
      ],
      "answer": 0
    },
    {
      "q": "Push to the remote.",
      "options": [
        "P",
        "F",
        "f",
        "B"
      ],
      "answer": 0
    },
    {
      "q": "Show the full Magit action menu.",
      "options": [
        "h",
        "c",
        "s",
        "q"
      ],
      "answer": 0
    }
  ],
  "markdown": [
    {
      "q": "Insert bold markup.",
      "options": [
        "SPC c s SPC b",
        "SPC c s SPC i",
        "SPC c c SPC p",
        "SPC c c SPC e"
      ],
      "answer": 0
    },
    {
      "q": "Preview the Markdown file in the browser.",
      "options": [
        "SPC c c SPC p",
        "SPC c c SPC e",
        "SPC c c SPC l",
        "SPC c o"
      ],
      "answer": 0
    },
    {
      "q": "Edit the code block at point.",
      "options": [
        "SPC c SPC '",
        "SPC c s SPC C",
        "SPC c c SPC e",
        "SPC c x SPC TAB"
      ],
      "answer": 0
    },
    {
      "q": "Export the document.",
      "options": [
        "SPC c c SPC e",
        "SPC c c SPC p",
        "SPC c c SPC l",
        "SPC c o"
      ],
      "answer": 0
    }
  ],
  "elisp": [
    {
      "q": "Evaluate the defun at point.",
      "options": [
        "SPC g x",
        "SPC c e",
        "SPC x e",
        "SPC m :"
      ],
      "answer": 0
    },
    {
      "q": "Byte-compile the current buffer.",
      "options": [
        "SPC c b",
        "SPC c f",
        "SPC c d",
        "SPC c e"
      ],
      "answer": 0
    },
    {
      "q": "Open Helpful docs for the symbol at point.",
      "options": [
        "SPC c d",
        "SPC h SPC k",
        "SPC c e",
        "SPC c SPC e"
      ],
      "answer": 0
    },
    {
      "q": "Evaluate the sexp before point.",
      "options": [
        "SPC x e",
        "SPC m :",
        "SPC g x",
        "SPC c e"
      ],
      "answer": 0
    }
  ],
  "gitcommit": [
    {
      "q": "Accept the AI-generated commit message.",
      "options": [
        "SPC c g",
        "SPC c a",
        "SPC c s",
        "SPC c t"
      ],
      "answer": 0
    },
    {
      "q": "Insert a Signed-off-by trailer.",
      "options": [
        "SPC c s",
        "SPC c a",
        "SPC c r",
        "SPC c t"
      ],
      "answer": 0
    },
    {
      "q": "Insert an Acked-by trailer.",
      "options": [
        "SPC c a",
        "SPC c s",
        "SPC c r",
        "SPC c p"
      ],
      "answer": 0
    },
    {
      "q": "Walk back to an older commit message from history.",
      "options": [
        "SPC m p",
        "SPC m n",
        "SPC c p",
        "SPC c SPC TAB"
      ],
      "answer": 0
    }
  ],
  "help-buffers": [
    {
      "q": "Follow the link at point in a help buffer.",
      "options": [
        "RET",
        "TAB",
        "l",
        "s"
      ],
      "answer": 0
    },
    {
      "q": "Go back in the help history.",
      "options": [
        "l",
        "RET",
        "s",
        "c"
      ],
      "answer": 0
    },
    {
      "q": "View the source of the symbol described.",
      "options": [
        "s",
        "c",
        "i",
        "r"
      ],
      "answer": 0
    },
    {
      "q": "Customize the variable or symbol at point.",
      "options": [
        "c",
        "s",
        "i",
        "q"
      ],
      "answer": 0
    }
  ],
  "info": [
    {
      "q": "Follow the node link under point.",
      "options": [
        "RET",
        "n",
        "p",
        "m"
      ],
      "answer": 0
    },
    {
      "q": "Search the manual index.",
      "options": [
        "i",
        "s",
        "g",
        "m"
      ],
      "answer": 0
    },
    {
      "q": "Go up to the parent node.",
      "options": [
        "u",
        "n",
        "p",
        "l"
      ],
      "answer": 0
    },
    {
      "q": "Go back in Info history.",
      "options": [
        "l",
        "r",
        "u",
        "q"
      ],
      "answer": 0
    }
  ],
  "comint": [
    {
      "q": "Interrupt the running subjob.",
      "options": [
        "SPC c c",
        "SPC c z",
        "SPC c o",
        "SPC c u"
      ],
      "answer": 0
    },
    {
      "q": "Delete accumulated output in the shell buffer.",
      "options": [
        "SPC c o",
        "SPC c c",
        "SPC c r",
        "SPC c e"
      ],
      "answer": 0
    },
    {
      "q": "Recall the previous command from input history.",
      "options": [
        "SPC m p",
        "SPC m n",
        "SPC c SPC .",
        "SPC c SPC TAB"
      ],
      "answer": 0
    },
    {
      "q": "Send EOF to the process.",
      "options": [
        "SPC c d",
        "SPC c c",
        "SPC c z",
        "SPC c u"
      ],
      "answer": 0
    }
  ]
};
