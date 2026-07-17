;;; workspace.el --- Workspace and layout management -*- lexical-binding: t -*-

;; Session management
(setq desktop-path '("~/.emacs.d/"))
(setq desktop-dirname "~/.emacs.d/")
(setq desktop-base-file-name ".emacs.desktop")
(desktop-save-mode 1)
(winner-mode 1)
(recentf-mode 1)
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
    
    ;; 2. まずメインのエディタ部分を上下に分割 (下30%をShell用)
    (split-window-below (floor (* (window-total-height) 0.7)))
    
    ;; 3. 下のウィンドウに移ってshell起動 (eatはWindowsネイティブでPTYエラーになるためshellを利用)
    (other-window 1)
    (shell)
    
    ;; 4. エディタに戻る
    (other-window -1)
    
    ;; 5. 最後にTreemacsを開く (左側に配置され、フォーカスが移る)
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
