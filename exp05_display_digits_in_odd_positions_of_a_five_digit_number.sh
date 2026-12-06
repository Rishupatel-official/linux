#!/usr/bin/env bash
read -r -p "Enter a five-digit number: " number
if [[ ! $number =~ ^[1-9][0-9]{4}$ ]]; then
    echo "Enter a five-digit positive number."
    exit 1
fi
printf 'Digits in positions 1, 3, and 5: %s %s %s\n' "${number:0:1}" "${number:2:1}" "${number:4:1}"
