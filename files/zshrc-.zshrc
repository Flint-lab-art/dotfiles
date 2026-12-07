# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# User theme
ZSH_THEME="ys"

# User plugins
plugins=(git zsh-autosuggestions zsh-syntax-highlighting z extract web-search)

source $ZSH/oh-my-zsh.sh

# User configuration
export EDITOR="nvim"
export VISUAL="nvim"

export PATH="/home/kody/.local/bin:$PATH"

export RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup
export RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup

# User aliases
alias vim="nvim"

alias ra="ranger"

alias ll='lsd -l'
alias la='lsd -la'
alias lt='lsd --tree'

alias ze="zellij"

alias dt="dotman"


# >>> clashctl >>>
export CLASHCTL_HOME=/home/kody/.clashctl
[ -s "$CLASHCTL_HOME/scripts/cmd/clashctl.sh" ] && . "$CLASHCTL_HOME/scripts/cmd/clashctl.sh"
# <<< clashctl <<<
export PATH="$PATH:$(go env GOPATH)/bin"
source "$HOME/.cargo/env"

function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    yazi "$@" --cwd-file="$tmp"

    if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi

    rm -f -- "$tmp"
}
