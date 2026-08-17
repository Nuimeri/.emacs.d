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
  (treemacs-follow-mode t)
  (defun my-treemacs-context-menu ()
    "Show Treemacs right-click menu from keyboard."
    (interactive)
    (treemacs-rightclick-menu (list 'mouse-3 (posn-at-point))))
  (defun my-treemacs-smart-open (&optional _)
    "Open .md and .txt in Emacs, otherwise use external app."
    (interactive)
    (let* ((node (treemacs-node-at-point))
           (path (treemacs-button-get node :path))
           (ext (file-name-extension path)))
      (if (and ext (member (downcase ext) '("md" "txt" "org" "el" "json" "yml" "yaml")))
          (treemacs-visit-node-default)
        (treemacs-visit-node-in-external-application))))

  (with-eval-after-load 'treemacs
    (treemacs-define-RET-action 'file-node-closed #'my-treemacs-smart-open)
    (treemacs-define-RET-action 'file-node-open #'my-treemacs-smart-open)
    (define-key treemacs-mode-map (kbd "<C-return>") 'my-treemacs-context-menu)
    (define-key treemacs-mode-map (kbd "C-RET") 'my-treemacs-context-menu)))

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
