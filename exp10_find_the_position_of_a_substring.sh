#!/usr/bin/env bash
read -r -p "Enter a string: " text
read -r -p "Enter the substring to find: " part
if [[ -z $part ]]; then
    echo "The substring must not be empty."
    exit 1
fi
if [[ $text == *"$part"* ]]; then
    prefix=${text%%"$part"*}
    printf 'The substring starts at position %d.\n' "$(( ${#prefix} + 1 ))"
else
    echo "Substring not found."
fi
