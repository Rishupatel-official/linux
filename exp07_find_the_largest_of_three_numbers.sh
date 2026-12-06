#!/usr/bin/env bash
read -r -p "Enter three integers: " a b c
for value in "$a" "$b" "$c"; do
    if [[ ! $value =~ ^-?(0|[1-9][0-9]*)$ ]]; then
        echo "Please enter three whole numbers."
        exit 1
    fi
done
largest=$a
(( b > largest )) && largest=$b
(( c > largest )) && largest=$c
printf 'Largest number: %d\n' "$largest"
