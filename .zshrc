export GOPROXY=https://goproxy.cn,direct
export ANDROID_HOME=$HOME/Android/Sdk

export PATH="$ANDROID_HOME/platform-tools:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.mimocode/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"

# Dotfiles
alias dotfiles='/usr/bin/git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'

eval "$(zoxide init zsh)"

ZSH_AUTOSUGGEST_STRATEGY=(
    history
    completion
)

HISTIGNORE="ls*:cd*:pwd:clear:exit:history:top:htop:jobs:fg:bg:which:whereis:env:printenv:git status"

# Oh my zsh setup
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="af"
plugins=(
    zsh-syntax-highlighting
    zsh-autosuggestions
    you-should-use
    git
    sudo
    docker
    laravel
    golang
    #pacman
)

source $ZSH/oh-my-zsh.sh

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"; if [ -f "${___MY_VMOPTIONS_SHELL_FILE}" ]; then . "${___MY_VMOPTIONS_SHELL_FILE}"; fi

# Apply http proxy function
apply_http_proxy() {
    if [ -z "$1" ]; then
        echo "Usage: apply_http_proxy <host:port>"
        echo "Example: apply_http_proxy 127.0.0.1:10809"
        return 1
    fi

    export HTTPS_PROXY="http://$1"
    export HTTP_PROXY="http://$1"
    export NO_PROXY="localhost,127.0.0.1"

    echo "HTTP proxy set to: http://$1"
    echo "NO_PROXY set to: $NO_PROXY"
}

unset_http_proxy() {
    unset HTTPS_PROXY HTTP_PROXY NO_PROXY
    echo "HTTP proxy unset."
}
