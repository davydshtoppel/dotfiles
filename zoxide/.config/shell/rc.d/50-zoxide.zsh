# zoxide (z, zi) for zsh. Loads after 10-omz.zsh, which runs compinit, so z gets
# completion, and before 90-starship.zsh, which adds its prompt hooks last.
(( $+commands[zoxide] )) || return 0
eval "$(zoxide init zsh)"
