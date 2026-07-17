;;; bootstrap.el --- Package Management -*- lexical-binding: t -*-

;; MELPAの追加とパッケージの初期化
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; use-packageの準備 (Emacs 29以降は標準だが明示的に確保)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))
(setq use-package-always-ensure t)

;; custom.elを分離してinit.elをクリーンに保つ
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(unless (file-exists-p custom-file)
  (write-region "" nil custom-file))
(load custom-file)

(provide 'bootstrap)
;;; bootstrap.el ends here
