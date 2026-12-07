;;; +async.el -*- lexical-binding: t; -*-

;; Emacs elisp is single-threaded; "async" here means every external
;; process, file mutation, and startup environment probe runs in a
;; subprocess or child Emacs instead of blocking the current command.
;; In-buffer work (font-lock, completion, org agenda grouping) stays
;; synchronous because it has to touch the current buffer.

(use-package! async
  :demand t
  :config
  ;; Byte-compile packages in a child Emacs instead of on first use.
  (async-bytecomp-package-mode 1))

;; Dired copy/rename/delete in a child Emacs. Listing has to stay synchronous
;; (dired needs it to draw the buffer), but mutations no longer freeze the UI.
(after! dired
  (when (require 'dired-async nil t)
    (dired-async-mode 1)))

(defun +async-process-string (name command callback)
  "Run COMMAND asynchronously under NAME.
CALLBACK receives (OK STDOUT STDERR), where OK is non-nil when the
process exited successfully.  Nothing is inserted into the current
buffer; stdout/stderr are collected in temporary buffers."
  (let ((out (generate-new-buffer (format " *%s-out*" name)))
        (err (generate-new-buffer (format " *%s-err*" name))))
    (condition-case error
        (make-process
         :name name
         :buffer out
         :stderr err
         :noquery t
         :command command
         :sentinel
         (lambda (proc _event)
           (when (memq (process-status proc) '(exit signal))
             (let ((ok (and (eq (process-status proc) 'exit)
                            (zerop (process-exit-status proc))))
                   (stdout (with-current-buffer out (buffer-string)))
                   (stderr (with-current-buffer err
                             (string-trim (buffer-string)))))
               (kill-buffer out)
               (kill-buffer err)
               (funcall callback ok stdout stderr)))))
      (error
       (when (buffer-live-p out) (kill-buffer out))
       (when (buffer-live-p err) (kill-buffer err))
       (funcall callback nil "" (error-message-string error))))))

(defun +async-in-buffer (delay fn)
  "Run FN in the current buffer after DELAY seconds of idle time."
  (let ((buffer (current-buffer)))
    (run-with-idle-timer
     delay nil
     (lambda ()
       (when (buffer-live-p buffer)
         (with-current-buffer buffer
           (funcall fn)))))))

;; Emacs launched by a desktop launcher (or a GUI daemon) does not inherit
;; the login shell PATH.  Import it with a subprocess after startup instead
;; of shelling out synchronously in init.el.  Shell-launched Emacs already
;; has the right PATH, so this is just a cheap no-op there.
(defun +async-import-shell-path ()
  "Import PATH from the login shell without blocking startup."
  (interactive)
  (when (and (not (eq system-type 'windows-nt))
             (getenv "SHELL"))
    (+async-process-string
     "dotfiles-shell-path"
     (list (getenv "SHELL") "-lc" "printf %s \"$PATH\"")
     (lambda (ok stdout _stderr)
       (when ok
         (let ((path (string-trim stdout)))
           (when (not (string-empty-p path))
             (setenv "PATH" path)
             (setq exec-path (split-string path path-separator))
             (message "dotfiles: imported login-shell PATH asynchronously"))))))))

(add-hook 'emacs-startup-hook
          (lambda ()
            (run-with-idle-timer 0.5 nil #'+async-import-shell-path)))
