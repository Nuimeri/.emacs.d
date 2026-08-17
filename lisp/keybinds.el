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


;; init.el を開く
(global-set-key (kbd "C-.") (lambda () (interactive) (find-file user-init-file)))
;; 最近開いたファイル (recentf)
(global-set-key (kbd "C-c r") 'recentf-open-files)
;; バッファの再読み込み
(global-set-key (kbd "C-x C-r") 'revert-buffer)
;; 全選択
(global-set-key (kbd "C-c a") 'mark-whole-buffer)
;; mv-ws / create-ws / add-pj で Treemacs のワークスペースやプロジェクト管理
(defalias 'mv-ws 'treemacs-switch-workspace)
(defalias 'create-ws 'treemacs-create-workspace)
(defalias 'add-pj 'treemacs-add-project-to-workspace)

;; Treemacsウィンドウへの移動
(global-set-key (kbd "M-0") 'treemacs-select-window)

;; コメントアウトトグル
(global-set-key (kbd "C-/") 'comment-line)

(provide 'keybinds)
;;; keybinds.el ends here
