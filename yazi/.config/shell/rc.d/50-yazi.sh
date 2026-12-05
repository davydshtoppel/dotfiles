# To install: https://yazi-rs.github.io/docs/installation
# y: run yazi, then cd to the directory it was in on quit.
# No yazi check: defining the function does not run yazi.

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
