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

## 新しいMacでのセットアップ

### 1. HomebrewとGitHub CLIを準備する

標準ターミナル（zsh）で実行する。Command Line Toolsが未導入なら、まず `xcode-select --install` を実行し、インストール完了を待つ。

[Homebrew](https://brew.sh/ja/) が未導入の場合だけ次を実行する。管理者認証を求められることがある。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

同じターミナルでHomebrewを有効にし、GitHub CLIを入れる。

```bash
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew install gh
```

### 2. 私用MacではBitwardenにログインする

会社Macは次の手順に進む。私用MacでBitwardenが未導入なら、ここで入れる。

```bash
brew install --cask bitwarden
```

Bitwardenを開いて保管庫を解除し、ブラウザで [GitHub](https://github.com/login) にログインする。すでにログイン済みなら次に進む。

### 3. GitHub CLIを認証してcloneする

ブラウザでログイン済みでも、初回は [GitHub CLIの認証](https://cli.github.com/manual/gh_auth_login) が必要。Git操作にはHTTPSを使う。

```bash
gh auth login --hostname github.com --git-protocol https --web
```

Gitの認証にもGitHub CLIを使うか聞かれたら `Yes` を選ぶ。ターミナルに表示されたコードをブラウザに入力し、対象アカウントで認証を許可する。

```bash
gh auth status
gh repo clone cl-kazumi-nakajima/dotfiles ~/dotfiles
```

### 4. セットアップを実行する

clone済みならここから再実行できる。Macに合わせてどちらか一方を実行する。

```bash
cd ~/dotfiles
bash setup.sh --private  # 私用Mac
```

```bash
cd ~/dotfiles
bash setup.sh            # 会社Mac
```

差分のある既存設定ファイルは `~/.dotfiles-backup.*` に退避する。スクリプト完了後は [手動設定](MANUAL.md) に進む。

会社Mac・私用Macともに mise で Node.js 24 と Temurin JDK 21 を導入し、グローバルの既定値にする。プロジェクトに mise のバージョン指定があれば、その指定が優先される。pnpm はプロジェクトで必要になった時点で導入する。asdf、Ruby、Ghostty、BetterTouchTool、Clipyは追加インストールしない。
