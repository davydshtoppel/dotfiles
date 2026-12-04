# To install: git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
#             ~/.fzf/install
# Options for bash and zsh on every OS. OS options: 50-fzf.darwin.sh, 50-fzf.linux.sh.
# Key bindings: 51-fzf.bash, 51-fzf.zsh.
# No fzf check: the options do no harm without fzf, and ~/.fzf/install puts
# fzf on PATH only later in .zshrc/.bashrc, where ~/.fzf.zsh still reads them.

export FZF_DEFAULT_OPTS="--style full"
export FZF_CTRL_T_OPTS="--preview 'fzf-preview.sh {} | head -200'"
