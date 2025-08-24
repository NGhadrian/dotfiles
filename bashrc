#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

PS1='$([ \j -gt 0 ] && echo [\j])[\u@\h \W]\$ '

# Default editor
export EDITOR=nvim

# Emacs keybindings
# set -o emacs

# Vim keybindings
# set -o vi

# User
if [ -n "$RANGER_LEVEL" ]; then
    export PS1="[ranger]$PS1"
fi

# Aliases
# Git
alias gp='git push'
alias gcom='git add . && git commit'
alias gst='git status'
alias gcl='git clone'
alias glog='git log --oneline --decorate --graph'

# X11 settings
# alias noblackscreen='xset s off; xset -dpms; xset s noblank'

# Terminal
alias ..='cd ..'
alias ...='cd ../..'
alias ls='exa'
alias l='exa -l'
alias ll='exa -l'
alias la='exa -la'
alias lr='exa -lR'
alias cat='bat'

# Systemctl
alias sc='sudo systemctl'

# Functions
function b {
    "$@" &> /dev/null &
}

function makedir {
    mkdir -p -- "$1" && cd -- "$1"
}

# Zoxide
eval "$(zoxide init bash)"

# Starship prompt
# eval "$(starship init bash)"
