@echo off
:: ==========================================
:: Emacsでファイルを開くためのバッチファイル
:: ==========================================

:: emacsclientw.exe にPATHが通っている前提の設定です
set "EMACSCLIENT=emacsclientw.exe"

:: もし上手く起動しない（PATHが通っていない）場合は、上の行の先頭に「:: 」を付けて無効化し、
:: 代わりに下の行のコメントアウト（::）を外してご自身の環境のフルパスを指定してください。
:: 例:
:: set "EMACSCLIENT=C:\Program Files\Emacs\x86_64\bin\emacsclientw.exe"
:: set "EMACSCLIENT=C:\msys64\mingw64\bin\emacsclientw.exe"

:: 起動コマンド (-n: 待たない, -a "": Emacs起動してない場合は新規起動)
start "" "%EMACSCLIENT%" -n -a "" "%~1"
