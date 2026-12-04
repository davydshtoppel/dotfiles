# Starship prompt for zsh. Loads after the lower-numbered snippets (90-), so after
# 10-omz.zsh, which sets ZSH_THEME="" when Oh My Zsh is installed and leaves the
# prompt to Starship. Put the loader line at the end of .zshrc, after other prompt hooks.
(( $+commands[starship] )) || return 0
eval "$(starship init zsh)"
