;;; terminal.el --- Terminal emulator -*- lexical-binding: t -*-

;; WindowsではネイティブでPTYがサポートされていないため、
;; eatやvtermなどの端末エミュレータは起動エラーになります。
;; 代わりに標準の `shell` を使ってPowerShellを動かします。

(global-set-key (kbd "C-`") 'shell)

(when (eq system-type 'windows-nt)
  (setq explicit-shell-file-name "powershell.exe")
  (setq explicit-powershell.exe-args '("-NoLogo" "-Command" "-")))

(provide 'terminal)
;;; terminal.el ends here
