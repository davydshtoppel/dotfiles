# To install: git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
#             ~/.fzf/install
# Options for bash and zsh. Key bindings: 51-fzf.bash and 51-fzf.zsh.
# No fzf check: the options do no harm without fzf, and ~/.fzf/install puts
# fzf on PATH only later in .zshrc/.bashrc, where ~/.fzf.zsh still reads them.

export FZF_DEFAULT_OPTS="--style full"
export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort' --color header:italic --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_CTRL_T_OPTS="--preview 'fzf-preview.sh {} | head -200'"
export FZF_ALT_C_OPTS="--preview 'ltree -C {} | head -200'"
