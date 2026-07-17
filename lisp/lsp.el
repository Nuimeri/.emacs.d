;;; lsp.el --- Language Server Protocol -*- lexical-binding: t -*-

(use-package eglot
  :ensure t
  :bind (("<f12>" . xref-find-definitions)
         ("M-<left>" . xref-pop-marker-stack)
         ("M-<right>" . xref-find-definitions))
  :config
  ;; eglotを遅延読み込み、またはフックで起動する設定は各言語モードで行います
  (setq eglot-autoshutdown t))

(provide 'lsp)
;;; lsp.el ends here
