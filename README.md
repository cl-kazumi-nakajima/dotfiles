# dotfiles

Apple silicon Mac向け。標準ターミナルで fish を使う。

## 初回セットアップ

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

Gitの名前とメールアドレスは手動で設定する。セットアップ後はOSのユーザー情報からの自動補完が無効になり、どちらかが未設定だとコミットできない。既存の設定は引き続き使われるため、初回コミット前に [手動設定と動作確認](MANUAL.md) で確認する。

## 再実行

clone済みなら以下のどちらかを実行する。差分のある既存設定は `~/.dotfiles-backup.*` に退避する。

```bash
bash ~/dotfiles/setup.sh --private  # 私用Mac
bash ~/dotfiles/setup.sh            # 会社Mac
```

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
