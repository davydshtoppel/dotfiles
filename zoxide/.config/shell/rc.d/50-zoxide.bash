# zoxide (z, zi) for bash. Loads before 90-starship.bash: Starship moves PROMPT_COMMAND
# (with zoxide's hook) into STARSHIP_PROMPT_COMMAND and runs it itself. zoxide's check
# then cannot find its hook and warns on the first z, so turn the check off.
command -v zoxide >/dev/null 2>&1 || return 0
export _ZO_DOCTOR=0
eval "$(zoxide init bash)"
