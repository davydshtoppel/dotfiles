# Sources ~/.config/shell/rc.d/* in name order: *.sh in bash and zsh, *.bash / *.zsh
# only in that shell, *.darwin.* / *.linux.* only on that OS. Other files are ignored.
_sh=${ZSH_VERSION:+zsh}${BASH_VERSION:+bash} _os=${OSTYPE%%[0-9-]*}
for _f in ~/.config/shell/rc.d/*; do
  case ${_f##*/} in *."$_os".*) ;; *.darwin.* | *.linux.*) continue ;; esac
  case $_f in *.sh | *."$_sh") . "$_f" ;; esac
done
unset _sh _os _f
