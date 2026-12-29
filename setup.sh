#!/bin/bash
set -euo pipefail

private=false
case "${1:-}" in
  --private) private=true ;;
  -h|--help) printf '%s\n' '使い方: bash setup.sh [--private]'; exit 0 ;;
  '') ;;
  *) printf '不明なオプション: %s\n' "$1" >&2; exit 2 ;;
esac
if (( $# > 1 )); then
  printf '%s\n' '使い方: bash setup.sh [--private]' >&2
  exit 2
fi

if [[ $(uname -s) != Darwin || $EUID -eq 0 ]] ||
   [[ $(sysctl -n hw.optional.arm64 2>/dev/null) != 1 ]]; then
  printf '%s\n' 'Apple silicon Macの通常ユーザーで実行する。' >&2
  exit 1
fi
if [[ $(uname -m) != arm64 ]]; then
  printf '%s\n' 'Rosettaを使わずに標準ターミナルを起動して再実行する。' >&2
  exit 1
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
cd "$repo_dir"

if ! xcode-select -p >/dev/null 2>&1 || ! xcrun --find clang >/dev/null 2>&1; then
  xcode-select --install || true
  printf '%s\n' 'Command Line Toolsのインストール後、同じコマンドを再実行する。' >&2
  exit 1
fi

brew=/opt/homebrew/bin/brew
if [[ ! -x $brew ]]; then
  installer=$(mktemp)
  trap 'rm -f -- "$installer"' EXIT
  curl --fail --silent --show-error --location \
    https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$installer"
  /bin/bash "$installer"
fi

"$brew" bundle --file "$repo_dir/Brewfile"
if "$private"; then
  "$brew" bundle --file "$repo_dir/Brewfile.private"
fi

backup_dir=''
install_config() {
  local relative_path=$1 source="$repo_dir/${2:-$1}" target="$HOME/$1"
  if [[ -f $target ]] && cmp -s "$source" "$target"; then
    return
  fi
  if [[ -d $target ]]; then
    printf '設定ファイルの配置先がディレクトリ: %s\n' "$target" >&2
    return 1
  fi
  mkdir -p -- "$(dirname -- "$target")"
  if [[ -e $target || -L $target ]]; then
    if [[ -z $backup_dir ]]; then
      backup_dir=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
      printf '既存設定の退避先: %s\n' "$backup_dir"
    fi
    mkdir -p -- "$(dirname -- "$backup_dir/$relative_path")"
    mv -- "$target" "$backup_dir/$relative_path"
  fi
  cp -- "$source" "$target"
}

install_config .config/fish/config.fish
install_config .config/starship.toml
install_config .config/git/dotfiles.gitconfig .gitconfig
git_cmd=/opt/homebrew/bin/git
git_include='~/.config/git/dotfiles.gitconfig'
if ! "$git_cmd" config --global --get-all include.path | grep -Fx -- "$git_include" >/dev/null; then
  "$git_cmd" config --global --add include.path "$git_include"
fi

/bin/bash "$repo_dir/macos.sh"
printf '残りの手動設定: %s\n' "$repo_dir/MANUAL.md"
