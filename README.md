# dotfiles

Apple silicon Mac向け。標準ターミナルで fish を使う。

## 初回セットアップ

「システム設定」→「プライバシーとセキュリティ」→「フルディスクアクセス」で「ターミナル」を許可し、⌘Q で終了して開き直す。別のアプリから実行する場合は、そのアプリを許可する。

標準ターミナル（zsh または fish）で、使うMacのコマンドを1つ実行する。[実行内容を確認する](bootstrap.sh)

**私用Mac**（私用アプリを含む）

```bash
/bin/bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/cl-kazumi-nakajima/dotfiles/main/bootstrap.sh) && eval "$script"' bootstrap --private
```

**会社Mac**

```bash
/bin/bash -c 'script=$(curl -fsSL https://raw.githubusercontent.com/cl-kazumi-nakajima/dotfiles/main/bootstrap.sh) && eval "$script"' bootstrap
```

Homebrew、GitHub CLI、Bitwardenを両方のMacに導入する。GitHub CLIが未認証ならBitwardenが開き、 `gh auth login` が始まる。Gitの認証には `Yes` を選び、表示されたコードをブラウザに入力する。認証後はHTTPSで `~/dotfiles` にcloneし、自動でセットアップを続ける。

完了したら [手動設定と動作確認](MANUAL.md) に進む。

## 再実行

`setup.sh` は開始時に、保護された `/Library/Application Support/com.apple.TCC/TCC.db` を開けるかどうかでフルディスクアクセスを確認する。ファイルの内容は読み取らない。確認できない場合は設定を変更する前に停止する。初回コマンドから実行した場合は、ツールの導入と clone まで完了しているので、権限を設定してアプリを再起動後、以下のコマンドで再開する。

clone済みなら以下のどちらかを実行する。差分のある既存設定は `~/.dotfiles-backup.*` に退避する。

```bash
bash ~/dotfiles/setup.sh --private  # 私用Mac
bash ~/dotfiles/setup.sh            # 会社Mac
```

事前チェックは目安。ポインタ設定などで `macos.sh` が権限エラーを表示したら、上記の許可とアプリの再起動を確認し、`bash ~/dotfiles/macos.sh` で macOS 設定だけを再実行する。完了後は [手動設定と動作確認](MANUAL.md) に進む。

<details>
<summary>ファイル構成と開発環境</summary>

| ファイル | 内容 |
|---|---|
| `bootstrap.sh` | 初回のツール導入、GitHub認証、clone |
| `setup.sh` | Homebrew、アプリ、CLI、設定ファイル、macOS設定をまとめて適用 |
| `Brewfile` | 基本CLI、Bitwarden、Chrome、Google日本語入力、Nani、VS Code |
| `Brewfile.private` | 私用Mac専用のアプリ |
| `setup-dev.sh` | miseで開発用ランタイムを導入。setup.shから呼び出す |
| `macos.sh` | 入力、トラックパッド、Finder、Dock、Spaces、スクリーンショット |
| `.config/` | fish と Starship |
| `.gitconfig` | 既存のGitエイリアスと色設定。新Macの既存設定に追加する |
| `.zshrc` | zsh用の基本設定 |
| [MANUAL.md](MANUAL.md) | 手動設定と確認 |

会社Mac・私用Macともに mise で Node.js 24 と Temurin JDK 21 を導入し、グローバルの既定値にする。プロジェクトに mise のバージョン指定があれば、その指定が優先される。pnpm はプロジェクトで必要になった時点で導入する。asdf、Ruby、Ghostty、BetterTouchTool、Clipyは追加インストールしない。

</details>
