#!/bin/bash
set -euo pipefail

if [[ $(uname -s) != Darwin || $EUID -eq 0 ]]; then
  printf '%s\n' 'macOSの通常ユーザーで実行する。' >&2
  exit 1
fi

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

defaults write -g AppleShowAllExtensions -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv

defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock mru-spaces -bool false
defaults write com.apple.screencapture location -string "$HOME/Desktop"
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

printf '%s\n' 'ログアウトして入り直した後、設定を確認する。'
