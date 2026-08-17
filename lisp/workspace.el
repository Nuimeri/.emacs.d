;;; workspace.el --- Workspace and layout management -*- lexical-binding: t -*-

;; Session management
(setq desktop-path '("~/.emacs.d/"))
(setq desktop-dirname "~/.emacs.d/")
(setq desktop-base-file-name ".emacs.desktop")
(desktop-save-mode 1)
(winner-mode 1)
(recentf-mode 1)
(setq recentf-max-saved-items 100)
(add-hook 'kill-emacs-hook #'recentf-save-list)
(savehist-mode 1)
(save-place-mode 1)

;; Setup default workspace layout
(defun my/setup-workspace ()
  "Setup the default workspace layout with Treemacs, Editor, and Terminal."
  (interactive)
  ;; グラフィカルなUIが立ち上がった後でレイアウトを組む
  (when (display-graphic-p)
    ;; 1. 開いているウィンドウを一つにする
    (delete-other-windows)
    
    ;; コマンドラインからファイル指定が無く、*scratch*が開いている場合はチートシートを表示
    (when (string= (buffer-name) "*scratch*")
      (find-file (expand-file-name "cheatsheet.md" user-emacs-directory)))
    
    ;; 2. 最後にTreemacsを開く (左側に配置され、フォーカスが移る)
    (treemacs)
    
    ;; 6. フォーカスをエディタに戻す
    (other-window 1)))

;; Emacs起動時フック
(add-hook 'emacs-startup-hook
          (lambda ()
            ;; delay a bit to allow packages to initialize completely
            (run-with-timer 0.1 nil #'my/setup-workspace)))

(provide 'workspace)
;;; workspace.el ends here
