# Only for interactive shells (bind/stty fail otherwise)
[[ $- == *i* ]] || return

# Disable ctrl+s (flow control)
stty -ixon

# fzf shell integration (dnf package, or a manual install)
if command -v fzf >/dev/null && fzf --bash >/dev/null 2>&1; then
    eval "$(fzf --bash)"
elif [ -f /usr/share/fzf/shell/key-bindings.bash ]; then
    source /usr/share/fzf/shell/key-bindings.bash
elif [ -f "$HOME/.fzf.bash" ]; then
    source "$HOME/.fzf.bash"
fi

# Custom bindings
bind '"\C-f": "f\nclear\n"'
bind '"\C-t": "t\nclear\n"'
bind '"\C-s": "s\nclear\n"'
bind '"\C-k": "kill_tmux_sessions\nclear\n"'

if command -v fzf >/dev/null; then
  __fzf_history__() {
    local selected
    selected=$(history | tac | sed 's/^ *[0-9]* *//' | fzf --height 40% --reverse --border)
    if [ -n "$selected" ]; then
      READLINE_LINE="$selected"
      READLINE_POINT=${#READLINE_LINE}
    fi
  }
  bind -x '"\C-r": __fzf_history__'
fi
