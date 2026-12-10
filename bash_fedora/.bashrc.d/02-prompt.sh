# Overrides the prompt from /etc/profile.d/bash-color-prompt.sh
PS1="\u@\h \[\e[32m\]\w \[\e[91m\]\$(parse_git_branch)\[\e[00m\]$ "
