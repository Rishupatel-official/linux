#!/usr/bin/env bash
read -r -p "Enter an integer from 0 to 20: " n
if [[ ! $n =~ ^(0|[1-9][0-9]*)$ ]] || (( n > 20 )); then
    echo "Enter a whole number from 0 to 20."
    exit 1
fi
factorial=1
for ((i=2; i<=n; i++)); do
    factorial=$((factorial * i))
done
printf '%d! = %d\n' "$n" "$factorial"
