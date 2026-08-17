# Emacs Cheat Sheet

## 🛠 カスタムキーバインド (Windowsライク)
| キーバインド | 動作 | 備考 |
|---|---|---|
| `C-c` | コピー | cua-mode |
| `C-v` | ペースト | cua-mode |
| `C-x` | カット | cua-mode |
| `C-z` | 元に戻す (Undo) | undo-fu |
| `C-S-z` | やり直し (Redo) | undo-fu |
| `C-c a` | 全選択 | mark-whole-buffer |
| `C-/` | コメントアウトの切替 | comment-line |
| `M-up` / `M-down` | 行の上下移動 | drag-stuff |
| `C-S-f` | ワークスペース（プロジェクト）内全体検索 | consult-ripgrep (※要ripgrep) |
| `M-y` | クリップボード履歴一覧 | consult-yank-pop |

## 🚀 拡張機能・ファイル操作
| キーバインド | 動作 | 備考 |
|---|---|---|
| `C-.` | 設定ファイル (init.el) を開く | |
| `C-RET` | カーソル位置のアクションメニュー | embark-act |
| `C-c r` | 最近開いたファイル | recentf |
| `C-x C-r` | バッファの再読み込み | revert-buffer |
| `C-@` | 外部ターミナル (pwsh) を今のフォルダで開く | my/open-external-terminal |

## 🌳 Treemacs (ファイルツリー) 操作
| キーバインド | 動作 | 備考 |
|---|---|---|
| `F8` | ツリーの表示 / 非表示 (トグル) | treemacs |
| `M-0` | ツリー画面へカーソル移動 | treemacs-select-window |
| `M-x mv-ws` | ワークスペース切り替え | treemacs-switch-workspace |
| `M-x create-ws` | 新規ワークスペース作成 | treemacs-create-workspace |
| `M-x add-pj` | ディレクトリ(プロジェクト)追加 | treemacs-add-project-to-workspace |
| `C-c C-p a` | 今開いているファイルのフォルダを追加 | treemacs-add-project-to-workspace |

## 📝 Emacsの基本ショートカット
| キーバインド | 動作 |
|---|---|
| `C-x C-s` | ファイルを保存 |
| `C-x C-w` | 名前を付けて保存 |
| `C-x C-f` | ファイルを開く |
| `C-x b` | バッファの切り替え |
| `C-x k` | バッファを閉じる |
| `C-x 1` | 他のウィンドウを閉じる (1画面にする) |
| `C-x 2` | ウィンドウを上下に分割 |
| `C-x 3` | ウィンドウを左右に分割 |
| `C-g` | コマンドのキャンセル・中断 |
