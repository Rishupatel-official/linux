#!/usr/bin/env bash
read -r -p "Enter four integers: " a b c d
for value in "$a" "$b" "$c" "$d"; do
    if [[ ! $value =~ ^-?(0|[1-9][0-9]*)$ ]]; then
        echo "Please enter exactly four whole numbers."
        exit 1
    fi
done
sum=$((a + b + c + d))
product=$((a * b * c * d))
average=$(awk -v total="$sum" 'BEGIN { printf "%.2f", total / 4 }')
printf 'Sum: %d\nAverage: %s\nProduct: %d\n' "$sum" "$average" "$product"
