# dotfiles

Apple silicon Mac向け。標準ターミナルで fish を使う。

| ファイル | 内容 |
|---|---|
| `setup.sh` | Homebrew、アプリ、CLI、設定ファイル、macOS設定をまとめて適用 |
| `Brewfile` | 基本CLI、Chrome、Google日本語入力、Nani、VS Code |
| `Brewfile.private` | 私用Mac専用のアプリ |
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

Node.jsとpnpmはプロジェクトの指定を確認してから導入する。現Macの通常シェルはHomebrew版のNode.js 26.12.0とpnpm 12.14.0を使用。新Macのバージョンと導入経路は未確定。asdf、Ruby、Ghostty、BetterTouchTool、Clipyは追加インストールしない。
