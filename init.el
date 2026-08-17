;;; init.el --- Emacs initialization -*- lexical-binding: t -*-

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(when (eq system-type 'windows-nt)
  (setq locale-coding-system 'cp932)
  (setq file-name-coding-system 'cp932))

;; lispディレクトリをload-pathに追加
(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))

;; 各設定モジュールの読み込み
(require 'bootstrap)
(require 'ui)
(require 'completion)
(require 'my-project)
(require 'my-treemacs)
(require 'git)
(require 'terminal)
(require 'lsp)
(require 'languages)
(require 'markdown)
(require 'editing)
(require 'workspace)
(require 'keybinds)

(require 'server)
(unless (server-running-p)
  (server-start))
;; emacsclientでファイルを開いた際に、新しいウィンドウを分割せず既存ウィンドウを使う
(setq server-window nil)

;; スタートページを無効化する
(setq inhibit-startup-screen t)

;;; init.el ends here
