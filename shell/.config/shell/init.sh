# Loader for ~/.config/shell/rc.d snippets, shared by bash and zsh.
# Add to .bashrc and .zshrc: [ -f ~/.config/shell/init.sh ] && . ~/.config/shell/init.sh
#
# Files load in name order (use NN- prefixes). The suffix selects who loads a file:
#   *.sh                     bash and zsh
#   *.bash / *.zsh           only that shell
#   *.darwin.* / *.linux.*   only that OS (any of the suffixes above)
# Other files are ignored. Machine-only snippets (for example rc.d/local.sh) are
# not tracked: stow this package with --no-folding so rc.d stays a real directory.
# Runs at top level, not in a function, so variables and options from snippets stay set.

_rc_sh=${ZSH_VERSION:+zsh}${BASH_VERSION:+bash}
[ -n "$_rc_sh" ] || return 0

case $OSTYPE in
  darwin*) _rc_os=darwin ;;
  linux*)  _rc_os=linux ;;
  *)       _rc_os=other ;;
esac

if [ -n "${ZSH_VERSION-}" ]; then
  eval '_rc_files=( ~/.config/shell/rc.d/*(N) )'   # no error when rc.d is empty
else
  _rc_files=( ~/.config/shell/rc.d/* )             # no match stays a literal, skipped below
fi

for _rc_f in "${_rc_files[@]}"; do
  case $_rc_f in
    *.sh | *."$_rc_sh") ;;
    *) continue ;;
  esac
  _rc_base=${_rc_f%.*}
  case $_rc_base in
    *.darwin | *.linux) [ "${_rc_base##*.}" = "$_rc_os" ] || continue ;;
  esac
  [ -r "$_rc_f" ] && . "$_rc_f"
done

unset _rc_sh _rc_os _rc_files _rc_f _rc_base
