;;; languages.el --- Language Specific Settings -*- lexical-binding: t -*-

;; Python
(use-package python
  :ensure nil
  :hook (python-mode . eglot-ensure)
  :custom
  (python-indent-offset 4))

;; 将来の言語設定用 (Java, Kotlin, TypeScript, Go, Rust)
;; (add-hook 'java-mode-hook 'eglot-ensure)
;; (add-hook 'typescript-ts-mode-hook 'eglot-ensure)

(provide 'languages)
;;; languages.el ends here
