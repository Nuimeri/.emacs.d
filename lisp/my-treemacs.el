;;; treemacs.el --- Explorer -*- lexical-binding: t -*-

(use-package treemacs
  :ensure t
  :defer t
  :bind
  (:map global-map
        ("<f8>" . treemacs)
        ("C-x t 1"   . treemacs-delete-other-windows)
        ("C-x t B"   . treemacs-bookmark)
        ("C-x t C-t" . treemacs-find-file)
        ("C-x t M-t" . treemacs-find-tag))
  :config
  (setq treemacs-width 35)
  (setq treemacs-is-never-other-window t)
  (treemacs-project-follow-mode t))

(use-package treemacs-all-the-icons
  :ensure t
  :after (treemacs all-the-icons)
  :config
  (treemacs-load-theme "all-the-icons"))

(use-package treemacs-magit
  :ensure t
  :after (treemacs magit))

(provide 'my-treemacs)
;;; my-treemacs.el ends here
