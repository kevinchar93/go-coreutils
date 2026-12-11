# shellcheck shell=bash
#
# shared bash helpers, source this file do not run it

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    echo "${BASH_SOURCE[0]} is a library: source it from another script do not run it"
    exit 2
fi

# Colour only for a human: stderr is a terminal and NO_COLOR isn't set
# (see https://no-color.org).
if [[ -t 2 && -z "${NO_COLOR:-}" ]]; then
  _lib_blue=$'\e[34m'
  _lib_yellow=$'\e[33m'
  _lib_red=$'\e[31m'
  _lib_reset=$'\e[0m'
else
  _lib_blue=''
  _lib_yellow=''
  _lib_red=''
  _lib_reset=''
fi

# Usage: _lib_log <colour> <label> <message...>
_lib_log() {
  local colour=$1 label=$2
  shift 2
  printf '%s%s%s %s\n' "$colour" "$label" "$_lib_reset" "$*" >&2
}

# Usage: log_info <message...>
log_info() {
  _lib_log "$_lib_blue" "info:" "$@"
}

# Usage: log_warn <message...>
log_warn() {
  _lib_log "$_lib_yellow" "warn:" "$@"
}

# Usage: log_error <message...>
log_error() {
  _lib_log "$_lib_red" "error:" "$@"
}

# Prints an error and exits the script.
# Usage: die <message> [exit status, default 1]
die() {
  error "$1"
  exit "${2:-1}"
}

array_contains() {
  local target="$1"
  shift
  for element in "$@"; do
    if [[ "$element" == "$target" ]]; then
      return 0
    fi
  done
  return 1
}