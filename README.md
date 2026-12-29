# dotfiles

Apple silicon Mac向け。標準ターミナルで fish を使う。

| ファイル | 内容 |
|---|---|
| `setup.sh` | Homebrew、アプリ、CLI、設定ファイル、macOS設定をまとめて適用 |
| `Brewfile` | 基本CLI、Chrome、Google日本語入力、Nani、VS Code |
| `Brewfile.private` | 私用Mac専用のアプリ |
| `setup-dev.sh` | miseで開発用ランタイムを導入。setup.shから呼び出す |
| `macos.sh` | 入力、トラックパッド、Finder、Dock、Spaces、スクリーンショット |
| `.config/` | fish と Starship |
| `.gitconfig` | 既存のGitエイリアスと色設定。新Macの既存設定に追加する |
| `.zshrc` | zsh用の基本設定 |
| [MANUAL.md](MANUAL.md) | 手動設定と確認 |

リポジトリをZIPでダウンロードして展開し、標準ターミナルで展開先に移動する。

```bash
bash setup.sh            # 会社Mac
bash setup.sh --private  # 私用Mac。基本セットと私用アプリ
```

Command Line Toolsのインストールを求められた場合は、完了後に同じコマンドを再実行する。Homebrewの初回導入では管理者認証が求められることがある。差分のある既存設定ファイルは `~/.dotfiles-backup.*` に退避する。スクリプト完了後は [手動設定](MANUAL.md) に進む。

会社Mac・私用Macともに mise で Node.js 24 と Temurin JDK 21 を導入し、グローバルの既定値にする。プロジェクトに mise のバージョン指定があれば、その指定が優先される。pnpm はプロジェクトで必要になった時点で導入する。asdf、Ruby、Ghostty、BetterTouchTool、Clipyは追加インストールしない。

## 私用MacのGitHub SSH設定

`bash setup.sh --private` は Bitwarden を含む私用アプリを導入し、最後に `setup-ssh.sh` を実行する。

1. `~/.ssh` に不足がある場合は、案内に従って [Google Drive](https://drive.google.com/) にログインし、自分の `.ssh` をダウンロードする。ZIPはリポジトリ外に展開し、鍵と設定の内容を確認する。
2. Finderで ⌘ + Shift + . を押して隠しファイルを表示し、展開した `.ssh` を選択する。⌥ + ⌘ + C で絶対パスをコピーし、ターミナルに貼り付けて Enter を押す。
3. スクリプトは `config`、`id_ed25519`、`id_ed25519.pub` のうち不足分だけをコピーする。既存ファイルの内容は保持し、毎回ディレクトリを 700、設定と秘密鍵を 600、公開鍵を 644 に設定する。3ファイルが揃っていればパスの入力は不要。
4. `ssh -T git@github.com` の初回確認では [GitHub公式のフィンガープリント](https://docs.github.com/ja/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) と一致した場合だけ `yes` を入力する。認証成功メッセージのユーザー名を確認する。[認証成功時の終了コードは 1](https://docs.github.com/ja/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection) となる。

中断や認証失敗の後は `bash setup-ssh.sh` でSSH設定だけ再実行できる。秘密鍵やバックアップのZIPはリポジトリに置かない。
