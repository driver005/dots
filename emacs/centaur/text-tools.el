;;; text-tools.el --- rotate-text + string-inflection -*- lexical-binding: t; -*-

;; `C-c v' prefix ("variants"), free in Centaur.

(use-package rotate-text
  :ensure nil
  :defer t
  :config
  (setq rotate-text-symbols
        '(("private" "protected" "public")
          ("true" "false")
          ("yes" "no")
          ("on" "off"))
        rotate-text-words
        '(("width" "height")
          ("min" "max")
          ("before" "after")
          ("start" "end"))))

(use-package string-inflection
  :ensure t
  :commands (string-inflection-cycle
             string-inflection-camelcase
             string-inflection-lower-camelcase
             string-inflection-underscore
             string-inflection-kebab-case
             string-inflection-upcase
             string-inflection-capitalize))

(defvar +variants-map (make-sparse-keymap) "Rotate/inflect commands.")
(global-set-key (kbd "C-c v") +variants-map)

(define-key +variants-map (kbd "r") #'rotate-text)
(define-key +variants-map (kbd "R") #'rotate-text-backward)
(define-key +variants-map (kbd "c") #'string-inflection-cycle)
(define-key +variants-map (kbd "a") #'string-inflection-camelcase)
(define-key +variants-map (kbd "l") #'string-inflection-lower-camelcase)
(define-key +variants-map (kbd "s") #'string-inflection-underscore)
(define-key +variants-map (kbd "k") #'string-inflection-kebab-case)
(define-key +variants-map (kbd "u") #'string-inflection-upcase)
(define-key +variants-map (kbd "t") #'string-inflection-capitalize)
