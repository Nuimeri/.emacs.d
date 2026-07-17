;;; terminal.el --- Terminal emulator -*- lexical-binding: t -*-

(use-package eat
  :ensure t
  :bind ("C-`" . eat)
  :config
  ;; PowerShellをデフォルトシェルとして利用する設定
  (setq eat-term-name "xterm-256color")
  (when (eq system-type 'windows-nt)
    (setq explicit-shell-file-name "powershell.exe")
    (setq explicit-powershell.exe-args '("-NoLogo" "-Command" "-"))))

(provide 'terminal)
;;; terminal.el ends here
