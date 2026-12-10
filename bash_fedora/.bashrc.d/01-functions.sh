parse_git_branch() {
    command -v git >/dev/null || return
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
}

# Set the wallpaper with swaybg: `setbg <image>`, or a random one from
# ~/Pictures/anime. Replaces any running swaybg (sway's own one is disabled
# with `swaybg_command -` in the sway config).
setbg() {
    command -v swaybg >/dev/null || return
    local img="$1"
    if [ -z "$img" ]; then
        img=$(find "$HOME/Pictures/anime" -maxdepth 1 -type f \
            \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) | shuf -n1)
    fi
    [ -f "$img" ] || return 1
    pkill -x swaybg
    setsid -f swaybg -m fill -i "$img" >/dev/null 2>&1
}

changebg() {
    setbg
}

# Pick a wallpaper with fzf, previewing it live
bb() {
    command -v fzf >/dev/null || return
    command -v fd >/dev/null || return
    local selected
    selected=$(fd ".*\.(png|jpg|jpeg)" "$HOME/Pictures/anime/" | fzf --algo=v1 --delimiter / --with-nth -1 \
        --preview='pkill -x swaybg; setsid -f swaybg -m fill -i {} >/dev/null 2>&1') || return
    setbg "$selected"
}

f() {
    command -v fzf >/dev/null || return
    command -v fd >/dev/null || return
    local selected
    selected=$(fd . "$HOME/code" --type d --min-depth 2 --max-depth 2 | fzf) || return
    cd "$selected"
}

t() {
    command -v fzf >/dev/null || return
    command -v tmux >/dev/null || return
    local sessions selected
    sessions=$(tmux ls 2>/dev/null) || { echo "No tmux sessions."; return 1; }
    selected=$(echo "$sessions" | fzf | awk -F: '{print $1}') || return
    tmux attach -t "$selected"
}

s() {
    command -v tmux >/dev/null || return
    tmux new-session -s "$(basename "$PWD")"
}

kill_tmux_sessions() {
    command -v tmux >/dev/null || return
    tmux kill-server && echo "Tmux server killed."
}
