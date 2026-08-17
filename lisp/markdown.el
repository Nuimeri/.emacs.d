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

(setq markdown-paste-image-directory "attachments")

(defun my-markdown-paste-smart ()
  "Paste image if clipboard has image, otherwise paste text."
  (interactive)
  ;; markdown-modeのバッファがファイルに紐付いているか確認
  (if (not buffer-file-name)
      (cua-paste nil)
    (let ((outfile (markdown-paste-image--new-file)))
      (if (markdown-paste-image--save outfile)
          (progn
            (insert (format "![](%s)" (file-relative-name outfile (file-name-directory buffer-file-name))))
            (message "Saved %s" (file-name-nondirectory outfile)))
        (cua-paste nil)))))

(with-eval-after-load 'markdown-mode
  (define-key markdown-mode-map (kbd "C-v") 'my-markdown-paste-smart))


;; デフォルトモードと scratch バッファのモードを markdown-mode に設定
(setq-default major-mode 'markdown-mode)
(setq initial-major-mode 'markdown-mode)

;; valignの導入 (Markdownの表を綺麗に整形)
(use-package valign
  :ensure t
  :hook ((markdown-mode . valign-mode)
         (org-mode . valign-mode)))

(provide 'markdown)
;;; markdown.el ends here
