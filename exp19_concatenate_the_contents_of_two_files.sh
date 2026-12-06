#!/usr/bin/env bash
read -r -p "Enter the first input file: " first
read -r -p "Enter the second input file: " second
read -r -p "Enter the output file: " output
if [[ ! -f $first || ! -f $second ]]; then
    echo "Both input files must exist."
    exit 1
fi
if [[ $output == "$first" || $output == "$second" ]]; then
    echo "Choose an output name different from the input files."
    exit 1
fi
if cat -- "$first" "$second" > "$output"; then
    printf 'Combined contents saved in %s.\n' "$output"
else
    echo "Could not create the output file."
    exit 1
fi
