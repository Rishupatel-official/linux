#!/usr/bin/env bash
read -r -p "Enter a non-negative integer: " number
read -r -p "Enter the digit to count (0-9): " target
if [[ ! $number =~ ^(0|[1-9][0-9]*)$ || ! $target =~ ^[0-9]$ ]]; then
    echo "Enter a non-negative integer and one digit from 0 to 9."
    exit 1
fi
count=0
for ((i=0; i<${#number}; i++)); do
    if [[ ${number:i:1} == "$target" ]]; then
        count=$((count + 1))
    fi
done
printf 'Digit %s occurs %d time(s).\n' "$target" "$count"
