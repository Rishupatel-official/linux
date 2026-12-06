#!/usr/bin/env bash
number=1
for ((row=1; row<=4; row++)); do
    for ((column=1; column<=row; column++)); do
        printf '%d ' "$number"
        number=$((number + 1))
    done
    printf '\n'
done
