#!/usr/bin/env bash
read -r -p "Enter the first string: " first
read -r -p "Enter the second string: " second
result="${first}${second}"
printf 'Concatenated string: %s\n' "$result"
printf 'Length: %d characters\n' "${#result}"
