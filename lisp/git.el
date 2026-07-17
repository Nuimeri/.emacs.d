;;; git.el --- Git Integration -*- lexical-binding: t -*-

(use-package magit
  :ensure t
  :bind (("C-x g" . magit-status)
         ("<f9>" . magit-status)
         ("C-x C-g" . magit-status)))

(use-package diff-hl
  :ensure t
  :init
  (global-diff-hl-mode)
  (diff-hl-margin-mode)
  :hook ((magit-pre-refresh . diff-hl-magit-pre-refresh)
         (magit-post-refresh . diff-hl-magit-post-refresh)))

(use-package magit-todos
  :ensure t
  :after magit
  :config (magit-todos-mode 1))

(provide 'git)
;;; git.el ends here
