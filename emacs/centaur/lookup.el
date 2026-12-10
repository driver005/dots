;;; lookup.el --- Online lookup providers -*- lexical-binding: t; -*-

;; Doom's `+lookup-provider-url-alist' equivalent, including the two providers
;; this config added there (ChatGPT and Google Gemini).

(defvar +lookup-provider-url-alist
  '(("ChatGPT" . "https://chatgpt.com/?q=%s")
    ("Google Gemini" . "https://gemini.google.com/app?prompt=%s&autosubmit=true")
    ("Google" . "https://google.com/search?q=%s")
    ("Google images" . "https://www.google.com/images?q=%s")
    ("Google maps" . "https://maps.google.com/maps?q=%s")
    ("DuckDuckGo" . "https://duckduckgo.com/?q=%s")
    ("DevDocs.io" . "https://devdocs.io/#q=%s")
    ("StackOverflow" . "https://stackoverflow.com/search?q=%s")
    ("Github" . "https://github.com/search?ref=simplesearch&q=%s")
    ("MDN" . "https://developer.mozilla.org/en-US/search?q=%s")
    ("Wikipedia" . "https://wikipedia.org/search-redirect.php?language=en&go=Go&search=%s"))
  "Providers for `+lookup/online'.")

(defvar +lookup-last-provider nil
  "Provider reused by `+lookup/online-at-point'.")

(defun +lookup/online (query provider)
  "Open PROVIDER's search URL with QUERY."
  (interactive
   (list (or (and (use-region-p)
                  (buffer-substring-no-properties (region-beginning) (region-end)))
             (thing-at-point 'symbol t)
             (read-string "Search: "))
         (completing-read "Provider: "
                          (mapcar #'car +lookup-provider-url-alist) nil t)))
  (let ((url (cdr (assoc provider +lookup-provider-url-alist))))
    (unless url (user-error "Unknown provider: %s" provider))
    (setq +lookup-last-provider provider)
    (browse-url (format url (url-hexify-string query)))))

(defun +lookup/online-at-point (&optional select-provider)
  "Look up the symbol at point online.
With prefix argument, prompt for the provider instead of reusing the last."
  (interactive "P")
  (let* ((query (or (thing-at-point 'symbol t)
                    (read-string "Search: ")))
         (provider (if (or select-provider (null +lookup-last-provider))
                       (completing-read "Provider: "
                                        (mapcar #'car +lookup-provider-url-alist)
                                        nil t)
                     +lookup-last-provider)))
    (+lookup/online query provider)))

(defun +lookup/online-select-provider ()
  "Look up the symbol at point, prompting for the provider."
  (interactive)
  (+lookup/online-at-point t))

(provide 'lookup)
