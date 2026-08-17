;;; ui.el --- User Interface -*- lexical-binding: t -*-

;; doom-themes
(use-package doom-themes
  :ensure t
  :config
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t)
  (load-theme 'doom-one t)
  (doom-themes-visual-bell-config)
  (doom-themes-org-config))

;; all-the-icons (M-x all-the-icons-install-fonts if icons don't show)
(use-package all-the-icons
  :ensure t
  :if (display-graphic-p))

;; doom-modeline
(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :custom ((doom-modeline-height 25)))

;; which-key
(use-package which-key
  :ensure t
  :init (which-key-mode)
  :config
  (setq which-key-idle-delay 0.3))

;; solaire-mode
(use-package solaire-mode
  :ensure t
  :config
  (solaire-global-mode +1))

;; ピクセル単位の滑らかなスクロール (Emacs 29+)
(pixel-scroll-precision-mode 1)

(provide 'ui)
;;; ui.el ends here
