# shellcheck shell=bash
#
# shared bash helpers, source this file do not run it

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    echo "${BASH_SOURCE[0]} is a library: source it from another script do not run it"
    exit 2
fi

is_command_registered() {
    local target="${1}_command"
    [[ $(type -t "$target") == "function" ]]
}

is_command_help_registered() {
    local target="${1}_help"
    [[ $(type -t "$target") == "function" ]]
}

help_command() {
    if [[ -z "${1:-}" ]]; then
        usage
        exit 0
    fi

    local help_target=$1
    shift

    if ! is_command_registered "$help_target";  then
        log_error "no help for unknown command '$help_target'"
        echo "Run $EXEC_SCRIPT_NAME help for available commands."
        exit 2
    fi

    if ! is_command_help_registered "$help_target";  then
        log_warn "no help message registered for command '$help_target'"
        echo "Run $EXEC_SCRIPT_NAME for basic help usage."
        exit 0
    fi

    "${help_target}_help" "$@"
}

help_help() {
    cat <<EOF
    help help
EOF
}
