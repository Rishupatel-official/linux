#!/usr/bin/env bash
read -r -p "Enter four integers: " a b c d
for value in "$a" "$b" "$c" "$d"; do
    if [[ ! $value =~ ^-?(0|[1-9][0-9]*)$ ]]; then
        echo "Please enter four whole numbers."
        exit 1
    fi
done
smallest=$a
(( b < smallest )) && smallest=$b
(( c < smallest )) && smallest=$c
(( d < smallest )) && smallest=$d
printf 'Smallest number: %d\n' "$smallest"
