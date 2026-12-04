# fzf key bindings and completion for zsh. Loads after 50-fzf.sh (options)
# and after 10-omz.zsh, because Oh My Zsh binds Ctrl-R too and the last binding wins.
(( $+commands[fzf] )) || return 0
source <(fzf --zsh)
