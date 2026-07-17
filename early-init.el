;;; early-init.el --- Early Initialization -*- lexical-binding: t -*-

;; 起動高速化: パッケージの自動ロードを無効化
(setq package-enable-at-startup nil)

;; 起動時のGC(ガベージコレクション)の閾値を最大化し、起動中のGC発生を防ぐ
(setq gc-cons-threshold most-positive-fixnum)

;; Emacs起動完了時にGCの閾値を適正値に戻す
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024))))

;; UIの初期化(起動時の無駄な描画を省く)
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)

(setq inhibit-splash-screen t)
(setq inhibit-startup-message t)

(provide 'early-init)
;;; early-init.el ends here
