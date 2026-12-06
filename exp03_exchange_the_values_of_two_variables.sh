#!/usr/bin/env bash
read -r -p "Enter the first value: " first
read -r -p "Enter the second value: " second
temp=$first
first=$second
second=$temp
printf 'After exchange: first = %s, second = %s\n' "$first" "$second"
