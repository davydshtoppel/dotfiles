# Starship prompt for bash. Loads after the lower-numbered snippets (90-): it sets
# PROMPT_COMMAND and the DEBUG trap, so nothing may change them after it. Put the
# loader line at the end of .bashrc, after direnv, zoxide and similar prompt hooks.
command -v starship >/dev/null 2>&1 || return 0
eval "$(starship init bash)"
