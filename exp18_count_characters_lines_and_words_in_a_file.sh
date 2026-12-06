#!/usr/bin/env bash
read -r -p "Enter a file name: " file
if [[ ! -f $file ]]; then
    echo "File not found."
    exit 1
fi
counts=$(wc -l -w -m < "$file")
read -r lines words characters <<< "$counts"
printf 'Lines: %s\nWords: %s\nCharacters: %s\n' "$lines" "$words" "$characters"
