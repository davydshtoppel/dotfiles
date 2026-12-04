# To install: git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
#             ~/.fzf/install
# Loaded by ~/.config/shell/init.sh (bash and zsh). Runs after 10-omz.zsh,
# because Oh My Zsh binds Ctrl-R too and the last binding wins.

command -v fzf >/dev/null 2>&1 || return 0

export FZF_DEFAULT_OPTS="--style full"
export FZF_CTRL_R_OPTS="--bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort' --color header:italic --header 'Press CTRL-Y to copy command into clipboard'"
export FZF_CTRL_T_OPTS="--preview 'fzf-preview.sh {} | head -200'"
export FZF_ALT_C_OPTS="--preview 'ltree -C {} | head -200'"
eval "$(fzf --${ZSH_VERSION:+zsh}${BASH_VERSION:+bash})"
