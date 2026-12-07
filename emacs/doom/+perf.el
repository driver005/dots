;;; +perf.el -*- lexical-binding: t; -*-

;; Increase process read size for LSP. 1 MB is enough; huge chunks delay
;; redisplay while Emacs parses a burst of JSON.
(setq read-process-output-max (* 1024 1024))

;; Optimize Garbage Collection thresholds. The old 256/512 MB thresholds
;; meant rare but multi-second GC pauses (cursor freezes/glitches); these
;; keep each pause short. Doom's +lsp optimization doubles the high value.
(setq gc-cons-threshold (* 32 1024 1024)
      gc-cons-percentage 0.1
      gcmh-high-cons-threshold (* 64 1024 1024)
      gcmh-low-cons-threshold (* 16 1024 1024)
      gcmh-idle-delay 1.0)

;; Don't auto-adjust vertical scroll for tall lines; this is a known source
;; of cursor-movement lag (line-move-partial). Doom sets it too; keep it
;; explicit so a future config change can't silently reintroduce the lag.
(setq auto-window-vscroll nil)

;; Don't fontify while input is pending; type first, redisplay after.
(when (boundp 'redisplay-skip-fontification-on-input)
  (setq redisplay-skip-fontification-on-input t))

;; JIT deferral to prevent scroll freezes. 0.1s is the range the Emacs
;; manual recommends: shorter values re-fontify and redo redisplay while
;; typing/scrolling; longer values leave visible unfontified rows.
(setq jit-lock-defer-time 0.1
      jit-lock-chunk-size 4096)

;; Native compilation and package byte-compiling stay off the UI thread.
(when (boundp 'native-comp-async-report-warnings-errors)
  (setq native-comp-async-report-warnings-errors 'silent))
(setq native-comp-deferred-compilation t)

;; Disable expensive features for large files. Lower the line-length trigger
;; from Doom's 5000: long minified/generated lines are where cursor movement
;; and font-lock stall even on capable machines.
(setq so-long-threshold 2000
      so-long-max-lines 100)
(global-so-long-mode 1)

;; Flyspell scans comments/strings; on huge files that scan is a visible
;; freeze. Keep misspelling checks for normal-sized buffers only.
(defun +perf-limit-flyspell-h ()
  (when (and (bound-and-true-p flyspell-mode)
             (> (buffer-size) (* 512 1024)))
    (flyspell-mode -1)))

(add-hook 'flyspell-mode-hook #'+perf-limit-flyspell-h)

;; Keep spelling in code comments, but never let it touch the typing path:
;; only idle timers, a little later than Doom's default. This is the
;; performance-safe way to keep +everywhere. Set it late too, because
;; Doom's own flyspell-lazy config runs after this file is loaded.
(defun +perf-flyspell-lazy-settings ()
  (when (boundp 'flyspell-lazy-idle-seconds)
    (setq flyspell-lazy-idle-seconds 2.0
          flyspell-lazy-extra-lazy t)))

(add-hook 'after-init-hook #'+perf-flyspell-lazy-settings)
(add-hook 'flyspell-mode-hook #'+perf-flyspell-lazy-settings)
(add-hook 'flyspell-lazy-mode-hook #'+perf-flyspell-lazy-settings)

;; Enable Garbage Collector Magic Hack
(use-package! gcmh
  :hook (doom-first-buffer . gcmh-mode))
