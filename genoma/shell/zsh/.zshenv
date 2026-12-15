# Floema's marks for zsh. Floema points ZDOTDIR here and keeps the person's
# own in FLOEMA_ZDOTDIR: it is given back at once, their .zshenv read from
# it, and the marks added as hooks (OSC 133: prompt, command, output, end;
# OSC 7: the folder).
if [ -n "${FLOEMA_ZDOTDIR+x}" ]; then
    if [ -n "$FLOEMA_ZDOTDIR" ]; then ZDOTDIR="$FLOEMA_ZDOTDIR"; else unset ZDOTDIR; fi
    unset FLOEMA_ZDOTDIR
fi
[ -f "${ZDOTDIR:-$HOME}/.zshenv" ] && . "${ZDOTDIR:-$HOME}/.zshenv"

if [[ -o interactive ]]; then
    autoload -Uz add-zsh-hook
    # A folder's path as a URI has it: every byte but the plain ones as %XX.
    # A name can hold anything, and written as it is an escape in it would
    # end the mark and speak to the terminal.
    __floema_path() {
        emulate -L zsh
        setopt no_multibyte
        local LC_ALL=C c out=
        for c in ${(s::)1}; do
            case $c in
                [A-Za-z0-9/._~-]) out+=$c ;;
                *) out+=%$(printf '%02X' $(( #c & 255 ))) ;;
            esac
        done
        print -rn -- $out
    }
    __floema_precmd() {
        local s=$?
        print -n "\e]133;D;$s\a\e]7;file://${HOST:-localhost}$(__floema_path "$PWD")\a\e]133;A\a"
        # The command's line starts where the prompt ends.
        [[ "$PS1" == *'133;B'* ]] || PS1="$PS1"$'%{\e]133;B\a%}'
        return $s
    }
    __floema_preexec() { print -n "\e]133;C\a" }
    add-zsh-hook precmd __floema_precmd
    add-zsh-hook preexec __floema_preexec
fi
