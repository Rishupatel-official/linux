#!/usr/bin/env bash
read -r -p "Enter a file name: " file
if [[ ! -f $file ]]; then
    echo "File not found."
    exit 1
fi
if [[ -x $file ]]; then
    echo "The file is executable."
elif chmod u+x -- "$file"; then
    echo "Execute permission added for the file owner."
else
    echo "Could not change the file permission."
    exit 1
fi
