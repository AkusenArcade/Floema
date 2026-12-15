# Floema's marks for bash (OSC 133: prompt, command, output, end; OSC 7:
# the folder), after the person's own ~/.bashrc. Floema starts bash with
# --rcfile pointing here.
[ -f ~/.bashrc ] && . ~/.bashrc

# A folder's path as a URI has it: every byte but the plain ones as %XX. A
# name can hold anything, and written as it is an escape in it would end the
# mark and speak to the terminal.
__floema_path() {
    local LC_ALL=C path=$1 c n i
    case "$path" in
        *[!A-Za-z0-9/._~-]*) ;;
        *) printf '%s' "$path"; return ;;
    esac
    for ((i = 0; i < ${#path}; i++)); do
        c=${path:i:1}
        case "$c" in
            [A-Za-z0-9/._~-]) printf '%s' "$c" ;;
            *) printf -v n '%d' "'$c"; printf '%%%02X' "$((n & 255))" ;;
        esac
    done
}

__floema_precmd() {
    local status=$?
    printf '\e]133;D;%s\a' "$status"
    printf '\e]7;file://%s%s\a' "${HOSTNAME:-localhost}" "$(__floema_path "$PWD")"
    printf '\e]133;A\a'
    # The command's line starts where the prompt ends.
    case "$PS1" in
        *'133;B'*) ;;
        *) PS1="$PS1"'\[\e]133;B\a\]' ;;
    esac
    return $status
}
PROMPT_COMMAND="__floema_precmd${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
# Printed after Return, before the command runs.
PS0='\[\e]133;C\a\]'"${PS0:-}"
