;;; project.el --- Project Management -*- lexical-binding: t -*-

;; Emacs標準のproject.elを利用する
(use-package project
  :ensure nil
  :bind (("C-p" . project-find-file)
         ("C-S-f" . project-find-regexp))
  :config
  ;; プロジェクトルートの自動認識等、基本的にはデフォルト設定で十分に動作します
  (setq project-vc-extra-root-markers '(".git" ".project" "package.json" "pom.xml")))

(provide 'my-project)
;;; my-project.el ends here
