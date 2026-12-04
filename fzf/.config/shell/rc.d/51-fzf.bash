# fzf key bindings and completion for bash. Loads after 50-fzf.sh (options).
command -v fzf >/dev/null 2>&1 || return 0
eval "$(fzf --bash)"
