#!/usr/bin/env bash
read -r -p "Enter two non-negative integers: " a b
for value in "$a" "$b"; do
    if [[ ! $value =~ ^(0|[1-9][0-9]*)$ ]]; then
        echo "Please enter non-negative whole numbers."
        exit 1
    fi
done
if (( a == 0 && b == 0 )); then
    echo "The GCD of 0 and 0 is undefined."
    exit 1
fi
while (( b != 0 )); do
    remainder=$((a % b))
    a=$b
    b=$remainder
done
printf 'GCD: %d\n' "$a"
