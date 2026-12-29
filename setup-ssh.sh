#!/bin/bash
set -euo pipefail
umask 077

dir="$HOME/.ssh"
files=(config id_ed25519 id_ed25519.pub)
if [[ -L $dir || ( -e $dir && ! -d $dir ) ]]; then
  printf '配置先を確認する: %s\n' "$dir" >&2
  exit 1
fi

missing=()
for file in "${files[@]}"; do
  target="$dir/$file"
  if [[ -L $target || ( -e $target && ! -f $target ) ]]; then
    printf '通常ファイル以外は変更できない: %s\n' "$target" >&2
    exit 1
  elif [[ ! -f $target ]]; then
    missing+=("$file")
  fi
done

if (( ${#missing[@]} )); then
  printf '不足しているファイル: %s\n' "${missing[*]}"
  cat <<'HELP'
Google Drive にログインし、自分の .ssh バックアップをダウンロードする。
ZIPをリポジトリ外で展開し、内容を確認する。Finderで隠しファイルを表示するには ⌘ + Shift + . を押す。
不足分だけをコピーする。中断した場合は bash setup-ssh.sh で再開できる。
HELP
  read -r -p '展開した .ssh の絶対パス（引用符なし）: ' source_dir || exit 1
  if [[ $source_dir != /* || ! -d $source_dir || -L $source_dir ]]; then
    printf '%s\n' 'バックアップのパスを確認する。' >&2
    exit 1
  fi
  for file in "${missing[@]}"; do
    if [[ ! -f $source_dir/$file || -L $source_dir/$file ]]; then
      printf 'バックアップを確認する: %s\n' "$file" >&2
      exit 1
    fi
  done
  mkdir -p "$dir"
  chmod 700 "$dir"
  for file in "${missing[@]}"; do
    cp -n "$source_dir/$file" "$dir/$file"
  done
fi

chmod 700 "$dir"
for file in "${files[@]}"; do
  [[ -f $dir/$file && ! -L $dir/$file ]] || exit 1
  case "$file" in
    *.pub) chmod 644 "$dir/$file" ;;
    *) chmod 600 "$dir/$file" ;;
  esac
done

printf '%s\n' '初回接続時は GitHub 公式のフィンガープリントと照合する。'
status=0
message=$(ssh -T git@github.com 2>&1) || status=$?
printf '%s\n' "$message"
if [[ $status != 1 || $message != *"You've successfully authenticated"* ]]; then
  printf '%s\n' 'GitHubのSSH認証を確認できなかった。設定を確認し、bash setup-ssh.sh を再実行する。' >&2
  exit 1
fi
