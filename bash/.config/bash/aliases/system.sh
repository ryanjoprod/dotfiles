## User aliases
alias update="yay -Syu --noconfirm"
alias sleep="sudo systemctl sleep --now"
alias shutdown="sudo systemctl poweroff --now"
alias upshut="yay -Syu --noconfirm && shutdown"
# alias neo_update="cd ~/Downloads/gits/neovim && git pull && make CMAKE_BUILD_TYPE=RelWithDebInfo && sudo make install"
alias attach="tmux attach -d -t 0"

# CD shortcut for World History Project
alias whp='cd ~/Documents/projects/whp'

# CD shortcut for Family Tree Lines Test Project
alias ftl='cd ~/Documents/projects/testing/sdl/family_tree_lines'

# CD shortcut for RV Control Center Project
alias rvcc='cd ~/Documents/projects/rvcc/website/v2/'

# CD shortcut for my c++ learning
alias cpp='cd ~/Documents/learning/learncpp/'

# CD shortcut for HOB
alias hob='cd ~/Documents/h.o.b/'

# Tree list shortcut
alias tdl='tree -d -I build'

# Make and change directory shortcut
alias mcd='read -p "Enter directory: " dir; mkdir "$dir" && cd "$dir"'
alias bmcd='read -p "Enter directory: " dir; cd ../; mkdir "$dir" && cd "$dir"'

# some more ls aliases
alias ll='ls -l'
alias la='ls -A'
alias l='ls -CF'
