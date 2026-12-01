# paths
typeset -U PATH path

export PNPM_HOME="$HOME/.local/share/pnpm"
export BUN_INSTALL="$HOME/.bun"

path=(
    "$PNPM_HOME"
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    "$HOME/go/bin"
    "$BUN_INSTALL/bin"
    $path
    /usr/local/go/bin
)

# zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "$ZINIT_HOME/zinit.zsh"

# plugins
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting

# keybindings
bindkey -e
bindkey '^P' up-line-or-history
bindkey '^N' down-line-or-history
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# completions
autoload -Uz compinit select-word-style
compinit -C
select-word-style bash

zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# history
setopt histignorealldups appendhistory sharehistory hist_ignore_space interactive_comments

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# aliases
alias ls='ls -lh --color=auto'
alias vim='nvim'
alias copy='wl-copy'

# fnm
eval "$(fnm env --use-on-cd --shell zsh)"

# fzf
source /usr/share/doc/fzf/examples/key-bindings.zsh
source /usr/share/doc/fzf/examples/completion.zsh

# editor
export EDITOR=nvim
export VISUAL=nvim

# prompt & cd
eval "$(starship init zsh)"
eval "$(zoxide init --cmd cd zsh)"

# local config
[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

