#!/usr/bin/env bash
if (( $# != 2 )); then
    echo "Usage: bash exp16.sh integer1 integer2"
    exit 1
fi
for value in "$@"; do
    if [[ ! $value =~ ^-?(0|[1-9][0-9]*)$ ]]; then
        echo "Both arguments must be whole numbers."
        exit 1
    fi
done
a=$1
b=$2
printf 'Sum: %d\nDifference (first - second): %d\nProduct: %d\n' "$((a + b))" "$((a - b))" "$((a * b))"
