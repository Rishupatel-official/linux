#!/usr/bin/env bash
if (( $# == 0 )); then
    echo "Usage: bash exp25.sh number1 number2 [number3 ...]"
    exit 1
fi
numbers=("$@")
for value in "${numbers[@]}"; do
    if [[ ! $value =~ ^-?(0|[1-9][0-9]*)$ ]]; then
        echo "All arguments must be whole numbers."
        exit 1
    fi
done
n=${#numbers[@]}
for ((i=0; i<n-1; i++)); do
    for ((j=0; j<n-i-1; j++)); do
        if (( numbers[j] < numbers[j+1] )); then
            temp=${numbers[j]}
            numbers[j]=${numbers[j+1]}
            numbers[j+1]=$temp
        fi
    done
done
printf 'Descending order: '
printf '%s ' "${numbers[@]}"
printf '\n'
