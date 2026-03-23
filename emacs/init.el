;; Disable unnecessary GUI bits
(tool-bar-mode 0)
(scroll-bar-mode 0)
(menu-bar-mode 0)

;; Load badwolf custom-theme
(add-to-list 'custom-theme-load-path "~/.config/emacs/themes")
(load-theme 'badwolf t)

(custom-set-variables
 ;; Set AuCTeX to use internal PDF viewing through the pdf-tools package
 '(TeX-source-correlate-mode t)
 '(TeX-view-program-selection
   '(((output-dvi has-no-display-manager) "dvi2tty")
     ((output-dvi style-pstricks) "dvips and gv") (output-dvi "xdvi")
     (output-pdf "PDF Tools") (output-html "xdg-open"))))

;; Necessary for pdf-tools
(add-hook 'LaTeX-mode-hook #'pdf-tools-install)
;; Auto-update PDF view on LaTeX compile
(add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer)
(setq TeX-save-query nil)
;; Enable cdlatex when editing files with AuCTeX
(add-hook 'LaTeX-mode-hook #'turn-on-cdlatex)

;; Org mode testing
;; This is primarily intended to service my note-taking
(setq org-startup-indented t)
(setq org-html-validation-link nil)
(setq org-highlight-latex-and-related '(latex script entities))
(add-hook 'org-mode-hook #'turn-on-org-cdlatex)
