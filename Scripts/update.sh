#!/usr/bin/env bash
# Update packages on Linux-based systems using settings from update.ini.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/update.ini"

do_update=false
do_upgrade=false
do_autoremove=false

# Check if the configuration file is found
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "Error: configuration file not found: $CONFIG_FILE" >&2
    exit 1
fi

while IFS='=' read -r key value || [[ -n "$key" ]]; do
    # Remove comments and whitespace
    key="${key%%#*}"
    value="${value%%#*}"
    key="$(printf '%s' "$key" | tr -d '[:space:]')"
    value="$(printf '%s' "$value" | tr -d '[:space:]')"

    [[ -z "$key" ]] && continue

    case "$key" in
        update)     setting="do_update" ;;
        upgrade)    setting="do_upgrade" ;;
        autoremove) setting="do_autoremove" ;;
        *)
            echo "Warning: ignoring unknown option '$key' in $CONFIG_FILE" >&2
            continue
            ;;
    esac

    case "${value,,}" in
        true|yes|1)  printf -v "$setting" '%s' true ;;
        false|no|0)  printf -v "$setting" '%s' false ;;
        *)
            echo "Error: invalid value '$value' for '$key' (use true or false)" >&2
            exit 1
            ;;
    esac
done < "$CONFIG_FILE"

if [[ "$do_update" == false && "$do_upgrade" == false && "$do_autoremove" == false ]]; then
    echo "Nothing to do: all options are disabled in $CONFIG_FILE"
    exit 0
fi

if [[ "$do_update" == true ]]; then
    echo "==> Updating package lists"
    sudo apt update
fi

if [[ "$do_upgrade" == true ]]; then
    echo "==> Upgrading packages"
    sudo apt upgrade
fi

if [[ "$do_autoremove" == true ]]; then
    echo "==> Removing unused packages"
    sudo apt autoremove
fi

read -rp "Press Enter to close..."