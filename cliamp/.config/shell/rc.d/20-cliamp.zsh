# cliamp completion for zsh. The script calls compdef, so it loads after 10-omz.zsh,
# which runs compinit.
(( $+commands[cliamp] )) || return 0
source <(cliamp completion zsh)
