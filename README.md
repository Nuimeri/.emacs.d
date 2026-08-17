# Windows-Friendly Modern Emacs Configuration

Windows 環境でモダンかつ直感的に操作できることを目指した Emacs 設定（`.emacs.d`）です。
デフォルトの Emacs の操作体系に馴染めない方でも、一般的なエディタと同じ感覚で操作できるように調整しています。

## ✨ 特徴 (Features)

- **Windowsライクな操作性**: `C-c` (コピー), `C-v` (ペースト), `C-x` (カット), `C-z` (Undo) など、OS標準のキーバインドをサポート（CUAモード・undo-fu）。
- **モダンなUIとワークスペース管理**: `Treemacs` によるサイドバーファイルツリーやプロジェクト管理。スタートアップ画面としてチートシートを自動表示。
- **Markdown エディタとしての強化**:
  - クリップボードの画像を `C-v` でそのままペーストし、指定ディレクトリに自動保存＆Markdownリンク化。
  - `valign` によるテーブルの自動整形。
- **ターミナル連携**: エディタ内からショートカット一つ (`C-@`) で、現在のディレクトリを開いた状態で外部ターミナル（Windows Terminal / PowerShell）を起動。
- **Emacs Server / Client**: エクスプローラー等から `emacsclientw.exe` 経由で開いた際に、ウィンドウ分割を防ぎシームレスに編集可能。

## 📥 インストール (Installation)

1. ご自身の環境に Emacs がインストールされていることを確認してください。
2. Windows のユーザーディレクトリ（通常は `C:\Users\あなたのユーザー名\AppData\Roaming`）にある `.emacs.d` をバックアップまたは削除します。
3. このリポジトリを `.emacs.d` としてクローンします。

```powershell
git clone https://github.com/Nuimeri/.emacs.d.git $env:APPDATA\.emacs.d
```

初回起動時に必要なパッケージが自動でダウンロードされます。
（※ 全体検索のショートカットを使用する場合は、システムに [ripgrep (rg)](https://github.com/BurntSushi/ripgrep) がインストールされている必要があります）

## 🚀 使い方とキーバインド (Usage & Keybinds)

**具体的なキーバインドやショートカット一覧は、以下のチートシートをご覧ください。**
起動時にも自動的に表示されます。

👉 **[キーバインド一覧・チートシート (cheatsheet.md)](cheatsheet.md)**

---

### その他の便利スクリプト
リポジトリ直下にある `OpenWithEmacs.bat` は、「エクスプローラーから送る（SendTo）」メニューに登録して、ファイルをEmacsクライアントで素早く開くためのバッチファイルです。お好みに合わせてショートカットを作成し、利用してください。

### Windows エクスプローラーの「既定のアプリ」設定
Windowsのエクスプローラーから `md` や `txt` などのファイルをダブルクリックで（`emacsclientw.exe` 経由で）開きたい場合、以下の設定を推奨します。

1. Windowsのシステム環境変数で、**変数名**: `ALTERNATE_EDITOR`、**変数値**: `runemacs.exe` を設定します。
2. Windowsの「既定のアプリ」設定で、対象の拡張子を `emacsclientw.exe` に紐づけます。

これにより、Emacsがまだ起動していない状態でダブルクリックしても、自動で新しいEmacsが立ち上がり、ファイルが開かれるようになります。（日本語パスも正しく処理されます）
