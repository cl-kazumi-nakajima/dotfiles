if status is-interactive
    # Commands to run in interactive sessions can go here
    eval (/opt/homebrew/bin/brew shellenv)
end

alias ll='ls -la'

# ディレクトリパスを省略しない
set -g fish_prompt_pwd_dir_length 0

# pnpm
set -gx PNPM_HOME "/Users/xxx/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# ruby
set -x LIBRARY_PATH $(brew --prefix zstd)/lib/

# mise
~/.local/bin/mise activate fish | source
set -gx PATH $HOME/.local/share/mise/bin $PATH

starship init fish | source


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/xxx/Downloads/google-cloud-sdk/path.fish.inc' ]; . '/Users/xxx/Downloads/google-cloud-sdk/path.fish.inc'; end
