;;; terminal.el --- Terminal emulator -*- lexical-binding: t -*-

;; WindowsではネイティブでPTYがサポートされていないため、
;; eatやvtermなどの端末エミュレータは起動エラーになります。
;; 代わりに標準の `shell` を使ってPowerShellを動かします。

(global-set-key (kbd "C-`") 'shell)

(when (eq system-type 'windows-nt)
  ;; powershellを対話モード(-Interactive)で起動する
  (setq explicit-shell-file-name "powershell.exe")
  (setq shell-file-name "powershell.exe")
  (setq explicit-powershell.exe-args '("-NoLogo" "-Interactive" "-NoProfile"))
  
  ;; PowerShellからの出力文字化け（文字コード）対策
  (add-hook 'shell-mode-hook
            (lambda ()
              (set-buffer-process-coding-system 'utf-8-dos 'utf-8-dos))))

(provide 'terminal)
;;; terminal.el ends here
