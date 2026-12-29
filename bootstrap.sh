#!/bin/bash
set -euo pipefail

main() {
  if (( $# > 1 )) || [[ $# == 1 && $1 != --private ]]; then
    printf '%s\n' '使い方: bash bootstrap.sh [--private]' >&2
    exit 2
  fi
  if [[ $(uname -s) != Darwin || $EUID -eq 0 ]]; then
    printf '%s\n' 'macOSの通常ユーザーで実行する。' >&2
    exit 1
  fi

  local repo=cl-kazumi-nakajima/dotfiles dir="$HOME/dotfiles"
  local brew=/opt/homebrew/bin/brew gh=/opt/homebrew/bin/gh
  if [[ -e $dir || -L $dir ]]; then
    printf '%s\n' '~/dotfiles が既にあるため中断。clone済みなら README の再実行手順を確認する。' >&2
    exit 1
  fi

  if [[ ! -x $brew ]]; then
    installer=$(mktemp)
    trap 'rm -f -- "$installer"' EXIT
    curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$installer"
    /bin/bash "$installer"
  fi
  eval "$("$brew" shellenv bash)"
  if [[ ! -x $gh ]]; then
    "$brew" install gh
  fi
  if [[ ! -d /Applications/Bitwarden.app ]]; then
    "$brew" install --cask bitwarden
  fi
  if ! "$gh" auth status --hostname github.com >/dev/null 2>&1; then
    open -a Bitwarden || printf '%s\n' '必要に応じてBitwardenを開く。'
    "$gh" auth login --hostname github.com --git-protocol https --web
  fi

  "$gh" repo clone "https://github.com/$repo.git" "$dir"
  /bin/bash "$dir/setup.sh" "$@"
}

main "$@"
