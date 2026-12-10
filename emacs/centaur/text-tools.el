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

(defvar +variants-map (make-sparse-keymap) "Rotate/inflect submenus.")
(defvar +rotate-map (make-sparse-keymap) "Rotate text.")
(defvar +inflect-map (make-sparse-keymap) "Identifier inflection.")

(global-set-key (kbd "C-c v") +variants-map)
(define-key +variants-map (kbd "r") +rotate-map)
(define-key +variants-map (kbd "i") +inflect-map)

(define-key +rotate-map (kbd "f") #'rotate-text)
(define-key +rotate-map (kbd "b") #'rotate-text-backward)

(define-key +inflect-map (kbd "c") #'string-inflection-cycle)
(define-key +inflect-map (kbd "a") #'string-inflection-camelcase)
(define-key +inflect-map (kbd "l") #'string-inflection-lower-camelcase)
(define-key +inflect-map (kbd "s") #'string-inflection-underscore)
(define-key +inflect-map (kbd "k") #'string-inflection-kebab-case)
(define-key +inflect-map (kbd "u") #'string-inflection-upcase)
(define-key +inflect-map (kbd "t") #'string-inflection-capitalize)

(with-eval-after-load 'which-key
  (which-key-add-key-based-replacements
    "C-c v" "variants"
    "C-c v r" "rotate text"
    "C-c v i" "inflect identifier"))
