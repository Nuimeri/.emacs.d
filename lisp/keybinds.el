;;; keybinds.el --- Global Keybindings -*- lexical-binding: t -*-

;; 多くのキーバインドは各モジュール（project.el, git.el, lsp.el 等）で設定済みです。
;; ここでは未割り当てのグローバルなキーバインドを定義します。

(global-set-key (kbd "C-S-f") 'consult-ripgrep)

;; 参考: その他の主要なキーバインド (設定済み)
;; <f8>       : treemacs
;; <f9>       : magit-status
;; C-`        : eat (terminal)
;; C-p        : project-find-file
;; <f12>      : xref-find-definitions (定義へ)
;; M-<left>   : xref-pop-marker-stack (戻る)
;; M-<right>  : xref-find-definitions (進む)

(provide 'keybinds)
;;; keybinds.el ends here
