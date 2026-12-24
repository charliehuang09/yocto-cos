#!/usr/bin/env bash
# Move the Jetson recovery payload cache aside so the flasher can regenerate it.
set -euo pipefail

usage() {
    printf 'Usage: %s [flash-directory]\n' "$0"
    printf 'The default is Git/jetson-flash under your home directory, including when invoked with sudo.\n'
}

if [[ ${1:-} == --help || ${1:-} == -h ]]; then
    usage
    exit 0
fi
if (( $# > 1 )); then
    usage >&2
    exit 2
fi

if (( $# == 1 )); then
    flash_dir=$1
else
    flash_home=$HOME
    if (( EUID == 0 )) && [[ -n ${SUDO_USER:-} ]]; then
        if ! passwd_entry=$(getent passwd -- "$SUDO_USER"); then
            printf 'Could not find the home directory for %s. Pass the flash directory explicitly.\n' "$SUDO_USER" >&2
            exit 1
        fi
        IFS=: read -r _ _ _ _ _ flash_home _ <<< "$passwd_entry"
    fi
    flash_dir="$flash_home/Git/jetson-flash"
fi
if [[ ! -d "$flash_dir" ]]; then
    printf 'Flash directory does not exist: %s\n' "$flash_dir" >&2
    exit 1
fi

cache_dir="$flash_dir/rcmdump_blob"
if [[ ! -e "$cache_dir" && ! -L "$cache_dir" ]]; then
    printf 'Flashing cache is already clear at %s\n' "$cache_dir"
    exit 0
fi
if [[ ! -d "$cache_dir" && ! -L "$cache_dir" ]]; then
    printf 'Expected a cache directory at %s\n' "$cache_dir" >&2
    exit 1
fi

backup_dir=$(mktemp -d -- "$flash_dir/rcmdump_blob.bak.XXXXXX")
# A rename within one parent works even when the cache directory is owned by another user.
backup_path=$backup_dir
if [[ -L "$cache_dir" ]]; then
    backup_path="$backup_dir/rcmdump_blob"
fi
if ! mv -T -- "$cache_dir" "$backup_path"; then
    rmdir -- "$backup_dir"
    exit 1
fi

printf 'Flashing cache moved to %s\n' "$backup_path"
