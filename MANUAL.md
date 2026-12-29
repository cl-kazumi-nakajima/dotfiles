# 手動セットアップ

- 会社指定の端末登録、VPN、セキュリティ設定を済ませる。Touch IDと必要なアカウントを設定する。
- 標準ターミナルの設定で「起動時に開くシェル」を「コマンド」にし、`/opt/homebrew/bin/fish` を指定する。新しいウィンドウで動作確認する。
- キーボード設定の「修飾キー」でCaps LockをControlにする。⌘と⌥の入れ替えは、必要な外付けキーボードだけに設定する。
- [Paco公式](https://paco.tools/ja)からインストールする。macOS 26以降とApple siliconが必要。初回権限とライセンスを設定する。
- VS Codeで同じアカウントにサインインし、Settings Syncを有効にする。設定、キーバインド、拡張機能の復元を確認する。
- 業務用のGit名・メールを設定し、GitHubで認証する。必要ならSSH鍵を新規作成する。認証情報はリポジトリに置かない。
- 会社MacではCodex、PostgreSQL、Redis、Terraformを業務で必要になった時点で追加する。私用MacのCodexアプリは `--private` で入る。

## 私用Macで追加するもの

- 必要に応じて、App Storeや公式の配布元から Kindle、Day One、Goodnotes、LINE、Microsoft To Do、Spark、Xcode、マイナポータル、e-Tax を入れる。
- Chromeにサインインし、Google Docs・Sheets・Slidesのショートカットや Notion Web Clipper を確認する。

## 確認

- Caps LockがControlとして動き、キー長押しで連続入力する。
- タップでクリックでき、スクロール方向が合っている。
- Finderの表示、Dockの自動非表示、Spacesの順序、スクリーンショットの保存先を確認する。Dockの固定アプリと順番は移行対象外。
- 標準ターミナルでfish、Starship、mise、direnvが動き、プロジェクト向けのNode.jsとpnpmが使える。
