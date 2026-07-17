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

(provide 'editing)
;;; editing.el ends here
