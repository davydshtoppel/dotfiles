# Sources ~/.config/shell/rc.d/* in name order: *.sh in bash and zsh, *.bash / *.zsh
# only in that shell, *.darwin.* / *.linux.* only on that OS. Other files are ignored.
__rc_sh=${ZSH_VERSION:+zsh}${BASH_VERSION:+bash} __rc_os=${OSTYPE%%[0-9-]*}
for __rc_f in ~/.config/shell/rc.d/*; do
  case ${__rc_f##*/} in *."$__rc_os".*) ;; *.darwin.* | *.linux.*) continue ;; esac
  case $__rc_f in *.sh | *."$__rc_sh") . "$__rc_f" ;; esac
done
unset __rc_sh __rc_os __rc_f
