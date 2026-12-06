# cliamp completion for bash. The script needs the bash-completion package
# (_get_comp_words_by_ref), so it does nothing without it. eval, not source <(...):
# bash 3.2 cannot source a process substitution.
command -v cliamp >/dev/null 2>&1 || return 0
declare -F _get_comp_words_by_ref >/dev/null || return 0
eval "$(cliamp completion bash)"
