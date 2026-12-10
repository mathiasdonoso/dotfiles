# Filesystem
# (ls/grep --color=auto aliases come from /etc/profile.d/colorls.sh and colorgrep.sh)
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'

# Git
command -v lazygit &>/dev/null && alias lg='lazygit'

# Background images (swaybg) — see setbg/bb in 01-functions.sh
alias bg='changebg'

# System
alias :q='exit'
alias resetkb='swaymsg input type:keyboard xkb_layout us,latam && swaymsg input type:keyboard xkb_options grp:alt_shift_toggle'
alias resetx='swaymsg output HDMI-A-1 mode 2560x1440@119.999Hz position 0 0 && swaymsg output eDP-1 position 2560 0'

# Alert for long running commands: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '"'"'s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'"'"')"'
