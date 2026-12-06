#!/usr/bin/env bash
read -r -p "Enter a five-digit number: " number
if [[ ! $number =~ ^[1-9][0-9]{4}$ ]]; then
    echo "Enter a five-digit positive number."
    exit 1
fi
reversed=""
for ((i=4; i>=0; i--)); do
    reversed+="${number:i:1}"
done
printf 'Reversed number: %s\n' "$reversed"
