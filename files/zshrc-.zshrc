
# ==========================================
# Environment
# ==========================================

export EDITOR="nvim"
export VISUAL="nvim"

export PATH="$HOME/.local/bin:$PATH"

export RUSTUP_DIST_SERVER="https://mirrors.tuna.tsinghua.edu.cn/rustup"
export RUSTUP_UPDATE_ROOT="https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup"


# ==========================================
# Completion Styles
# ==========================================

# Disable Zsh's default completion menu (fzf-tab handles selection)
zstyle ':completion:*' menu no

# Case-insensitive completion
zstyle ':completion:*' matcher-list \
    '' \
    'm:{a-zA-Z}={A-Za-z}'

# Group completion
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*:options' description 'yes'

# Completion colors
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}


# ==========================================
# Antidote
# ==========================================

source "/usr/share/zsh-antidote/antidote.zsh"

# Initialize completion system
autoload -Uz compinit
compinit

# Load plugins (fzf-tab must load after compinit)
antidote load


# ==========================================
# fzf-tab
# ==========================================

zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' switch-group '<' '>'

# Preview directory contents
zstyle ':fzf-tab:complete:cd:*' fzf-preview \
    'lsd --color=always --icon=always -- "$realpath"'

# Preview files and directories
zstyle ':fzf-tab:complete:*:*' fzf-preview \
    'if [[ -d "$realpath" ]]; then
        lsd --color=always --icon=always -- "$realpath"
    elif [[ -f "$realpath" ]]; then
        bat --color=always --style=numbers --paging=never --line-range=:100 -- "$realpath" 2>/dev/null
    fi'


# ==========================================
# CLI Tools
# ==========================================

alias vim="nvim"

alias ll='lsd -l'
alias la='lsd -la'
alias lt='lsd --tree'

alias dt="dotman"


# ==========================================
# Go
# ==========================================

if command -v go >/dev/null 2>&1; then
    export PATH="$(go env GOPATH)/bin:$PATH"
fi


# ==========================================
# Rust
# ==========================================

[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"


# ==========================================
# ClashCTL
# ==========================================

export CLASHCTL_HOME="$HOME/.clashctl"

if [[ -s "$CLASHCTL_HOME/scripts/cmd/clashctl.sh" ]]; then
    source "$CLASHCTL_HOME/scripts/cmd/clashctl.sh"
fi


# ==========================================
# Yazi
# ==========================================

function y() {
    local tmp cwd

    tmp="$(mktemp -t "yazi-cwd.XXXXXX")" || return 1

    yazi "$@" --cwd-file="$tmp"

    if [[ -f "$tmp" ]]; then
        cwd="$(<"$tmp")"

        if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
            builtin cd -- "$cwd"
        fi
    fi

    rm -f -- "$tmp"
}


# ==========================================
# Atuin - Shell History
# ==========================================

eval "$(atuin init zsh --disable-up-arrow)"


# ==========================================
# Zoxide - Smart Directory Navigation
# ==========================================

eval "$(zoxide init zsh)"


# ==========================================
# Starship - Prompt
# ==========================================

eval "$(starship init zsh)"


# ==========================================
# Zellij 启动器
# ==========================================

ze() {
    local projects_dir="$HOME/Projects"
    local current_dir="${PWD:A}"
    local target_dir="${projects_dir:A}"

    # Projects 目录及其子目录使用 Codex 布局
    if [[ "$current_dir" == "$target_dir" || "$current_dir" == "$target_dir"/* ]]; then
        command zellij --layout codex
    else
        # 其他目录使用默认布局
        command zellij
    fi
}

