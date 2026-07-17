;;; markdown.el --- Markdown configuration -*- lexical-binding: t -*-

(use-package markdown-mode
  :ensure t
  :mode ("\\.md\\'" . gfm-mode) ;; 汎用的には github-flavored-markdown (gfm-mode) が便利
  :init
  (setq markdown-command "multimarkdown")
  :config
  (setq markdown-enable-math t))

(use-package mermaid-mode
  :ensure t
  :mode ("\\.mmd\\'" . mermaid-mode))

;; 既存の markdown-paste-image.el を読み込む
(require 'markdown-paste-image)

(provide 'markdown)
;;; markdown.el ends here
