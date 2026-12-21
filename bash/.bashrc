#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# Source extra files
source ~/.config/bash/aliases/cmake.sh
source ~/.config/bash/aliases/git.sh
source ~/.config/bash/aliases/system.sh

eval "$(starship init bash)"
export PATH="$HOME/.local/bin:$PATH"
