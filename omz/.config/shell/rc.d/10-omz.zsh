# To install: sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
# Custom plugins:
#   git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
#   git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
# Loaded by ~/.config/shell/init.sh (zsh only), before 51-fzf.zsh.
# Runs compinit (Oh My Zsh does it, or the else branch), so later snippets can call compdef.

[[ -z "$ZSH" ]] && [[ -d "$HOME/.oh-my-zsh" ]] && export ZSH="$HOME/.oh-my-zsh"

if [[ -n "$ZSH" ]]; then
  ZSH_THEME=""
  plugins=(
    git
    ssh
    sdk
    sudo
    brew
    scala
    gradle
    spring
    docker
    docker-compose
    colored-man-pages
    extract
    copypath
    dirhistory
    zsh-autosuggestions
    zsh-syntax-highlighting
  )
  source $ZSH/oh-my-zsh.sh
elif ! (( $+functions[compdef] )); then
  autoload -Uz compinit && compinit -i   # -i: skip insecure dirs, do not ask
fi
