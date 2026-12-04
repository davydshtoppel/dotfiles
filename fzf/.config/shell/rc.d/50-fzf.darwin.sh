# fzf options for macOS: Ctrl-Y copies with pbcopy; Alt-C preview with ltree.
export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort' --color header:italic --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_ALT_C_OPTS="--preview 'ltree -C {} | head -200'"
