;;; editing.el --- Editing utilities -*- lexical-binding: t -*-

(use-package expand-region
  :ensure t
  :bind ("C-=" . er/expand-region))

(use-package multiple-cursors
  :ensure t
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))

(use-package hungry-delete
  :ensure t
  :config
  (global-hungry-delete-mode))

(use-package undo-fu
  :ensure t
  :bind (("C-z" . undo-fu-only-undo)
         ("C-S-z" . undo-fu-only-redo)))


;; WindowsのC-c (コピー), C-v (ペースト), C-x (カット)を有効化
(cua-mode t)
(defun my-smart-c-return ()
  "Dispatch C-RET depending on the current mode."
  (interactive)
  (if (derived-mode-p 'treemacs-mode)
      (call-interactively 'my-treemacs-context-menu)
    (call-interactively 'cua-set-rectangle-mark)))

(with-eval-after-load 'cua-base
  (define-key cua-global-keymap (kbd "<C-return>") 'my-smart-c-return)
  (define-key cua-global-keymap (kbd "C-RET") 'my-smart-c-return))

;; M-up / M-down で行を上下に入れ替え
(use-package drag-stuff
  :ensure t
  :config
  (drag-stuff-global-mode 1)
  (drag-stuff-define-keys))

(provide 'editing)
;;; editing.el ends here
