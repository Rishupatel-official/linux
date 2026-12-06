#!/usr/bin/env bash
read -r -p "Enter a five-digit number: " number
if [[ ! $number =~ ^[1-9][0-9]{4}$ ]]; then
    echo "Enter a five-digit positive number."
    exit 1
fi
sum=0
for ((i=0; i<5; i++)); do
    digit=${number:i:1}
    sum=$((sum + digit))
done
printf 'Sum of digits: %d\n' "$sum"
