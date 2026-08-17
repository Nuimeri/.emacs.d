;;; terminal.el --- Terminal emulator -*- lexical-binding: t -*-

;; WindowsではネイティブでPTYがサポートされていないため、
;; eatやvtermなどの端末エミュレータは起動エラーになります。
;; 代わりに標準の `shell` を使ってPowerShellを動かします。

;; C-@ は外部ターミナル起動に割り当てます

(when (eq system-type 'windows-nt)
  ;; powershellを対話モード(-Interactive)で起動する
  (setq explicit-shell-file-name "powershell.exe")
  (setq shell-file-name "powershell.exe")
  (setq explicit-powershell.exe-args '("-NoLogo" "-NoProfile"))
  
  ;; PowerShellからの出力文字化け（文字コード）対策
  (add-hook 'shell-mode-hook
            (lambda ()
              (set-buffer-process-coding-system 'utf-8-dos 'utf-8-dos))))

;; 外部ターミナルを起動する関数 (C-c t)
(defun my/open-external-terminal ()
  "Open external terminal (pwsh) in the current directory."
  (interactive)
  (let* ((dir (directory-file-name (expand-file-name default-directory)))
         (win-dir (replace-regexp-in-string "/" "\\\\" dir)))
    ;; Emacsの内部プロセス管理(cmd経由)ではなく、WindowsネイティブAPIで直接起動する
    (if (executable-find "wt.exe")
        (w32-shell-execute "open" "wt.exe" (format "-d \"%s\" pwsh.exe" win-dir))
      (w32-shell-execute "open" "pwsh.exe" (format "-WorkingDirectory \"%s\"" win-dir)))))

(global-set-key (kbd "C-@") 'my/open-external-terminal)

(provide 'terminal)
;;; terminal.el ends here
