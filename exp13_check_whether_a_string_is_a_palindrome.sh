#!/usr/bin/env bash
read -r -p "Enter a string: " text
reversed=""
for ((i=${#text}-1; i>=0; i--)); do
    reversed+="${text:i:1}"
done
if [[ $text == "$reversed" ]]; then
    echo "The string is a palindrome."
else
    echo "The string is not a palindrome."
fi
