#!/bin/bash
set -euo pipefail

if [[ $(uname -s) != Darwin || $EUID -eq 0 ]]; then
  printf '%s\n' 'macOSの通常ユーザーで実行する。' >&2
  exit 1
fi

# defaults は保護されたドメインへの書き込み拒否を汎用エラーで返すことがある。
defaults() {
  local message status
  if message=$(LC_ALL=C command defaults "$@" 2>&1); then
    if [[ -n $message ]]; then printf '%s\n' "$message"; fi
    return 0
  else
    status=$?
  fi
  printf '%s\n' "$message" >&2
  case "$message" in
    *"Operation not permitted"*|*"Permission denied"*|*"Could not write domain"*|*"権限がありません"*|*"許可されていません"*)
      printf '%s\n' \
        '書き込み権限を確認してください。「システム設定」→「プライバシーとセキュリティ」→「フルディスクアクセス」で実行元のアプリ（ターミナルなど）を許可してください。' \
        'アプリを完全に終了して開き直し、macos.sh を再実行してください。' >&2
      ;;
  esac
  return "$status"
}

defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false
defaults write -g NSAutomaticCapitalizationEnabled -bool false
defaults write -g NSAutomaticQuoteSubstitutionEnabled -bool false

defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write -g com.apple.mouse.scaling -float 2.5
defaults write -g com.apple.swipescrolldirection -bool false
defaults write com.apple.universalaccess mouseDriverCursorSize -float 4.0
# ポインタの枠線は白、塗りつぶしはピンク
defaults write com.apple.universalaccess cursorOutline -dict \
  red -float 1 green -float 1 blue -float 1 alpha -float 1
defaults write com.apple.universalaccess cursorFill -dict \
  red -float 1 green "<real>0.61683482926769695</real>" blue "<real>0.84285174407595165</real>" alpha -float 1
defaults write com.apple.universalaccess cursorIsCustomized -bool true

defaults write -g AppleShowAllExtensions -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv

defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock mru-spaces -bool false
defaults write com.apple.screencapture location -string "$HOME/Desktop"

# 指定したショートカットだけを更新する。
set_shortcut() {
  local id=$1 ascii=$2 keycode=$3 modifiers=$4
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$id" \
    "<dict><key>enabled</key><true/><key>value</key><dict>
      <key>type</key><string>standard</string><key>parameters</key><array>
        <integer>$ascii</integer><integer>$keycode</integer><integer>$modifiers</integer>
      </array></dict></dict>"
}

set_shortcut 27 65535 48 524288 # ⌥Tab 同じアプリの次のウインドウへ切り替え
set_shortcut 28 51 20 1179648  # ⇧⌘3 全画面を保存
set_shortcut 29 51 20 1441792  # ⌃⇧⌘3 全画面をコピー
set_shortcut 30 52 21 393216   # ⌃⇧4 選択範囲を保存
set_shortcut 31 52 21 1179648  # ⇧⌘4 選択範囲をコピー
set_shortcut 184 53 23 1179648 # ⇧⌘5 撮影・収録オプション

defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

printf '%s\n' 'ログアウトして入り直した後、設定を確認する。'
