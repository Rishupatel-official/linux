#!/usr/bin/env bash
read -r -p "Enter a positive integer n: " n
if [[ ! $n =~ ^[1-9][0-9]*$ ]]; then
    echo "Enter a positive whole number."
    exit 1
fi
awk -v n="$n" 'BEGIN {
    sum = 0
    for (i = 1; i <= n; i++) sum += 1 / i
    printf "Sum of the series: %.6f\n", sum
}'
