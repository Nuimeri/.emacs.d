;;; completion.el --- Search and Completion -*- lexical-binding: t -*-

;; Vertico: Minibuffer completion UI
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

;; Orderless: Completion style
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

;; Consult: Practical search and navigation commands
(use-package consult
  :ensure t
  :bind (("C-s" . consult-line)
         ("C-M-l" . consult-imenu)
         ("M-y" . consult-yank-pop)
         ;; ("C-x b" . consult-buffer) ; if you want to override standard
         ))

;; Marginalia: Annotations in minibuffer
(use-package marginalia
  :ensure t
  :init
  (marginalia-mode))

;; Embark: Actions for minibuffer and buffers
(use-package embark
  :ensure t
  :bind
  (("C-<return>" . embark-act)
   ("C-h B" . embark-bindings)))

(use-package embark-consult
  :ensure t
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

;; Corfu: In-buffer completion UI
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 2)
  (corfu-auto-delay 0.0)
  (corfu-quit-no-match 'separator)
  :init
  (global-corfu-mode))

;; Cape: Completion At Point Extensions
(use-package cape
  :ensure t
  :init
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-elisp-block)
  (add-to-list 'completion-at-point-functions #'cape-keyword))

(provide 'completion)
;;; completion.el ends here
