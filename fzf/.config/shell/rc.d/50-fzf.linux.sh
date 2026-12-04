# fzf options for Linux: Ctrl-Y copies with OSC 52 (the terminal sets its own
# clipboard, so it works over ssh and without a desktop); Alt-C preview with tree.
export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(printf \"\\033]52;c;%s\\a\" \"\$(echo -n {2..} | base64 -w0)\" > /dev/tty)+abort' --color header:italic --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -200'"
