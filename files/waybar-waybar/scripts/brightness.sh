#!/usr/bin/env bash

# Dell S2340L DDC/CI brightness control
VCP=10
STEP=5

get_brightness() {
    ddcutil getvcp "$VCP" 2>/dev/null |
        sed -nE 's/.*current value = *([0-9]+), max value = *([0-9]+).*/\1 \2/p'
}

case "$1" in
up | down)
    values=$(get_brightness)

    if [[ -z "$values" ]]; then
        exit 1
    fi

    read -r current max <<<"$values"

    if [[ "$1" == "up" ]]; then
        new=$((current + STEP))
    else
        new=$((current - STEP))
    fi

    ((new > max)) && new=$max
    ((new < 0)) && new=0

    if ((new != current)); then
        ddcutil setvcp "$VCP" "$new" >/dev/null 2>&1
    fi
    ;;

down | up)
    ;;

esac

values=$(get_brightness)

if [[ -n "$values" ]]; then
    read -r current max <<<"$values"
    percent=$((current * 100 / max))
    printf '󰃠  %s%%\n' "$percent"
else
    printf '󰃠  N/A\n'
fi
