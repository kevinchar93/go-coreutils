#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PROJECT_BIN_DIR="$SCRIPT_DIR/bin"
PROJECT_CMD_DIR="$SCRIPT_DIR/cmd"
PROJECT_INTERNAL_DIR="$SCRIPT_DIR/bin"

source "$SCRIPT_DIR/scripts/lib.sh"
source "$SCRIPT_DIR/scripts/tasklib.sh"

EXEC_SCRIPT_NAME=$0

BIN_NAMES=()
shopt -s nullglob
for bin_dir in "$PROJECT_CMD_DIR"/*/; do
    bin_dir_path="${bin_dir%/}"
    BIN_NAMES+=("$(basename "$bin_dir_path")")
done
shopt -u nullglob

usage() {
    cat <<EOF
The ./task.sh cli is a tool for working with the code in this repo.

Usage: ./task.sh <command> [arguments]

Commands:
    bin     Print the directory with the binaries
    build   Build a single binary or all of the binaries in the project.
    test    Run a specific test collection or all test collections.
    tidy    Run go mod to add missing & remove unsused modules

Use "./task.sh help <command>" for more information about a command.
EOF
}

bin_command() {
    if [[ "$#" -gt 1 ]]; then
        log_error "unknown arguments $*"
        printf "\n"
        bin_help
    else
        echo "$PROJECT_BIN_DIR"
    fi
}

bin_help() {
    cat <<EOF
Print out the projects bin directory where binaries are built to.

Usage: ./task.sh bin
EOF
}

build_command() {
    if [[ $# -lt 1 ]]; then
        mkdir -p "$PROJECT_BIN_DIR"
        go build -o "$PROJECT_BIN_DIR" "${PROJECT_CMD_DIR}/..."
        exit $?
    fi
}

build_help() {
    cat <<EOF
Build a single binary or all of the binaries in the project.

Usage: ./task.sh build [bin-name]

    Running the command with no "bin-name" will build all.

    Binaries available to build:
EOF
printf "      %s\n" "${BIN_NAMES[@]}"
}

test_command() {
    echo "test_command"
}

test_help() {
    cat <<EOF
    test help
EOF
}

tidy_command() {
    echo "tidy_command" "$@"
}

tidy_help() {
    cat <<EOF
    tidy help
EOF
}

main() {
    if [[ $# -lt 1 ]]; then
        usage
        exit 2
    fi

    local command_name=$1
    shift

    if is_command_registered "$command_name"; then
        "${command_name}_command" "$@"
    else
        log_error "unknown command '$EXEC_SCRIPT_NAME $command_name'"
        echo "Run $EXEC_SCRIPT_NAME help for usage."
    fi
}

main "$@"
