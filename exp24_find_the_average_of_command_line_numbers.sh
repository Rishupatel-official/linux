#!/usr/bin/env bash
if (( $# == 0 )); then
    echo "Usage: bash exp24.sh number1 number2 [number3 ...]"
    exit 1
fi
for value in "$@"; do
    if [[ ! $value =~ ^-?([0-9]+)(\.[0-9]+)?$ ]]; then
        echo "All arguments must be numbers."
        exit 1
    fi
done
printf '%s\n' "$@" | awk '{ sum += $1; count++ } END { printf "Average: %.2f\n", sum / count }'
