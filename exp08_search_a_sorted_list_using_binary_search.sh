#!/usr/bin/env bash
read -r -p "How many non-negative numbers are in the sorted list? " count
if [[ ! $count =~ ^[1-9][0-9]*$ ]]; then
    echo "Enter a positive count."
    exit 1
fi
numbers=()
read -r -p "Enter $count numbers in ascending order: " -a numbers
if (( ${#numbers[@]} != count )); then
    echo "You must enter exactly $count numbers."
    exit 1
fi
for value in "${numbers[@]}"; do
    if [[ ! $value =~ ^(0|[1-9][0-9]*)$ ]]; then
        echo "Use non-negative whole numbers."
        exit 1
    fi
done
for ((i=1; i<count; i++)); do
    if (( numbers[i] < numbers[i-1] )); then
        echo "The list must be sorted in ascending order."
        exit 1
    fi
done
read -r -p "Enter the number to search for: " target
if [[ ! $target =~ ^(0|[1-9][0-9]*)$ ]]; then
    echo "Enter a non-negative whole number."
    exit 1
fi
low=0
high=$((count - 1))
found=-1
while (( low <= high )); do
    mid=$(((low + high) / 2))
    if (( numbers[mid] == target )); then
        found=$mid
        break
    elif (( numbers[mid] < target )); then
        low=$((mid + 1))
    else
        high=$((mid - 1))
    fi
done
if (( found >= 0 )); then
    printf '%s found at position %d.\n' "$target" "$((found + 1))"
else
    printf '%s was not found.\n' "$target"
fi
