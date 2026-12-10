# Cargo / Rust
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# GVM (Go version manager) — only needed when managing multiple Go versions
[ -s "$HOME/.gvm/scripts/gvm" ] && source "$HOME/.gvm/scripts/gvm"

# Interactive-only below (completions)
[[ $- == *i* ]] || return

# uv (Python)
command -v uv &>/dev/null && eval "$(uv generate-shell-completion bash)"

# Bun
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Jujutsu
command -v jj >/dev/null 2>&1 && source <(jj util completion bash)
