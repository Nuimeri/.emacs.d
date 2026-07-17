;;; init.el --- Emacs initialization -*- lexical-binding: t -*-

;; lispディレクトリをload-pathに追加
(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))

;; 各設定モジュールの読み込み
(require 'bootstrap)
;; (require 'ui)
;; (require 'completion)
;; (require 'project)
;; (require 'treemacs)
;; (require 'git)
;; (require 'terminal)
;; (require 'lsp)
;; (require 'languages)
;; (require 'markdown)
;; (require 'editing)
;; (require 'workspace)
;; (require 'keybinds)

;;; init.el ends here
