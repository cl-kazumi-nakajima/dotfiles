if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end
if status is-interactive
    alias ll 'ls -la'
    set -g fish_prompt_pwd_dir_length 0
    if command -q mise
        mise activate fish | source
    end
    if command -q starship
        starship init fish | source
    end
    if command -q direnv
        direnv hook fish | source
    end
end
