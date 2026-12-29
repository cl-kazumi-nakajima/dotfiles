if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
alias ll='ls -la'
if command -v direnv >/dev/null; then
  eval "$(direnv hook zsh)"
fi
