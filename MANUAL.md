# 手動セットアップ

- 会社指定の端末登録、VPN、セキュリティ設定を済ませる。Touch IDと必要なアカウントを設定する。
- 標準ターミナルの設定で「起動時に開くシェル」を「コマンド」にし、`/opt/homebrew/bin/fish` を指定する。新しいウィンドウで動作確認する。
- キーボード設定の「修飾キー」でCaps LockをControlにする。⌘と⌥の入れ替えは、必要な外付けキーボードだけに設定する。
- 「システム設定」→「アクセシビリティ」→「ディスプレイ」→「ポインタ」で、サイズを最大（4倍）にする。枠線の色は白（`#FFFFFF`）、塗りつぶしの色はピンク（`#FF9DD7`）にする。
- [Paco公式](https://paco.tools/ja)からインストールする。macOS 26以降とApple siliconが必要。初回権限とライセンスを設定する。
- VS Codeで同じアカウントにサインインし、Settings Syncを有効にする。設定、キーバインド、拡張機能の復元を確認する。
- 各リポジトリで `git config --local user.name "表示名"` と `git config --local user.email "メールアドレス"` を実行する。メールを公開したくない場合はGitHubの「Settings → Emails」にあるnoreplyアドレスを使い、ユーザー名変更後も確認する。
- 初回コミット前に `git var GIT_AUTHOR_IDENT` と `git var GIT_COMMITTER_IDENT` で記録される名前とメールを確認する。`gh auth status` でアカウントも確認する。認証情報はリポジトリに置かない。
- 会社MacではCodex、PostgreSQL、Redis、Terraformを業務で必要になった時点で追加する。私用MacのCodexアプリは `--private` で入る。

## セットアップ後の動作確認

- Caps LockがControlとして動き、キー長押しで連続入力する。
- 白い枠線のピンクのポインタが大きく表示される。タップでクリックでき、スクロール方向が合っている。
- メニューバーにバッテリー残量が％で表示される。出ない場合は「システム設定 → メニューバー → バッテリー → バッテリーオプション」で「割合（%）を表示」をオンにする。
- Finderの表示、Dockの自動非表示、Spacesの順序、スクリーンショットの保存先を確認する。Dockの固定アプリと順番は移行対象外。
- 標準ターミナルでfish、Starship、mise、direnvが動く。ホームディレクトリで `node --version` と `javac -version` を実行し、Node.js 24 と JDK 21 を確認する。
- Kotlinの学習では、Gradle Wrapper付きのKotlin/JVMプロジェクトを開き、プロジェクトのディレクトリで `./gradlew test` を実行する。
