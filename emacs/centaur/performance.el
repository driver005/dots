;;; performance.el --- Async helpers and redisplay/GC tuning -*- lexical-binding: t; -*-

;; Centaur already defers packages, uses package-quickstart, gcmh and a tuned
;; early-init. These are the extra tricks that paid off in the Doom config.

;; Async byte-compilation and async Dired operations.
(use-package async
  :ensure t
  :demand t
  :config
  (async-bytecomp-package-mode 1)
  (when (require 'dired-async nil t)
    (dired-async-mode 1)))

;; Startup profiler, only when invoked.
(use-package esup
  :ensure t
  :commands esup)

;; Larger process reads help Eglot/LSP; 1 MB is enough and avoids redisplay
;; stalls from huge JSON bursts.
(setq read-process-output-max (* 1024 1024))

;; Short GC pauses instead of rare multi-second ones.
(setq gc-cons-threshold (* 32 1024 1024)
      gc-cons-percentage 0.1
      gcmh-high-cons-threshold (* 64 1024 1024)
      gcmh-low-cons-threshold (* 16 1024 1024)
      gcmh-idle-delay 1.0)

;; Avoid the known line-move-partial cursor lag on tall lines.
(setq auto-window-vscroll nil)

;; Type first, redisplay after; keep font-lock from stealing input time.
(when (boundp 'redisplay-skip-fontification-on-input)
  (setq redisplay-skip-fontification-on-input t))
(setq jit-lock-defer-time 0.1
      jit-lock-chunk-size 4096)

;; Generated keymap dumps are huge (KEYMAP.full.md ~800 KB); opening them in
;; markdown-mode starts marksman/Eglot and font-lock over tens of thousands of
;; lines. Keep them as plain text.
(add-to-list 'auto-mode-alist '("\\`KEYMAP\\(\\.full\\)?\\.md\\'" . fundamental-mode))

;; Long/minified lines stall font-lock and cursor movement.
(setq so-long-threshold 2000
      so-long-max-lines 100)
(global-so-long-mode 1)

;; Never let flyspell scan huge buffers during typing.
(defun +perf-limit-flyspell-h ()
  (when (and (bound-and-true-p flyspell-mode)
             (> (buffer-size) (* 512 1024)))
    (flyspell-mode -1)))
(add-hook 'flyspell-mode-hook #'+perf-limit-flyspell-h)

;; Eglot: do not block startup, keep the event buffer small.
(with-eval-after-load 'eglot
  (setq eglot-sync-connect nil
        eglot-connect-timeout 30
        eglot-autoshutdown t
        eglot-events-buffer-size 0))

;; Completion: fewer popups while typing, less redisplay work.
(with-eval-after-load 'corfu
  (setq corfu-auto-delay 0.3
        corfu-auto-prefix 3
        corfu-preselect 'first))

(when (boundp 'native-comp-async-jobs-number)
  (setq native-comp-async-jobs-number nil))  ; use all cores

(when (boundp 'native-comp-async-report-warnings-errors)
  (setq native-comp-async-report-warnings-errors 'silent))
