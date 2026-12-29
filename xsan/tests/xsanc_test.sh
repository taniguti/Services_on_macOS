#!/bin/bash
# Run with bash. Never touch an installed xsanctl or require sudo.
set -eu

script="$(cd "$(dirname "$0")/.." && pwd)/xsanc"
# Verify the same entry point used in the README before sourcing its functions.
help_output="$(/bin/bash "$script" help)"
# shellcheck source=../xsanc
source "$script"

# Use shell builtins and functions only, including for the missing-tool case.
PATH=/nonexistent
id() { echo "${uid:-0}"; }

check() {
    local expected_status=$1 expected_output=$2 actual_status=0 output
    shift 2
    output="$(xsan_main "$@" 2>&1)" || actual_status=$?
    if [[ $actual_status != "$expected_status" || $output != "$expected_output" ]]; then
        printf 'Failed: xsanc %s (status %s, output %s)\n' "$*" "$actual_status" "$output" >&2
        exit 1
    fi
}

usage="$(xsan_usage)"
[[ $help_output == "$usage" && $usage == *'xsanc mount VOLUME'* ]]
check 0 "$usage"
check 0 "$usage" -h
check 0 "$usage" --help
check 127 'xsanc: xsanctl not found. Requires macOS Big Sur or later.' list

xsanctl() {
    printf '%s' "$#"
    printf ' <%s>' "$@"
    return "${native_status:-0}"
}

check 0 '1 <list>' list
check 0 '1 <list>' status
check 0 '2 <mount> <Video Files>' mount 'Video Files'
check 0 '2 <unmount> <*>' unmount '*'
native_status=37 check 37 '2 <mount> <Archive>' mount Archive
uid=501 check 1 'xsanc: run with sudo.' status

check 2 "$usage" dropVolume Archive
check 2 "$usage" list Archive
check 2 "$usage" status Archive
check 2 "$usage" mount
check 2 "$usage" mount ''
check 2 "$usage" mount -f
check 2 "$usage" unmount --all
check 2 "$usage" unmount Archive Extra

echo 'xsanc tests passed'
