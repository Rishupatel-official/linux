#!/usr/bin/env bash
read -r -p "Enter a file name: " file
if [[ ! -f $file ]]; then
    echo "File not found."
    exit 1
fi
if [[ -L $file ]]; then
    echo "Please use a regular file, not a symbolic link."
    exit 1
fi
temp=$(mktemp -- "${file}.XXXXXX") || exit 1
if tr '[:lower:]' '[:upper:]' < "$file" > "$temp" && chmod --reference="$file" "$temp" && mv -- "$temp" "$file"; then
    echo "File contents converted to uppercase."
else
    rm -f -- "$temp"
    echo "Could not convert the file."
    exit 1
fi
