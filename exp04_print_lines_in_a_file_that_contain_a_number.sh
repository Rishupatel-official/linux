#!/usr/bin/env bash
read -r -p "Enter a file name: " file
if [[ ! -f $file ]]; then
    echo "File not found."
    exit 1
fi
if ! grep -nE '[0-9]' -- "$file"; then
    echo "No lines containing a number were found."
fi
