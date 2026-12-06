#!/usr/bin/env bash
read -r -p "Enter a seven-digit number: " number
if [[ ! $number =~ ^[1-9][0-9]{6}$ ]]; then
    echo "Enter a seven-digit positive number."
    exit 1
fi
printf 'Alternate digits: %s %s %s %s\n' "${number:0:1}" "${number:2:1}" "${number:4:1}" "${number:6:1}"
