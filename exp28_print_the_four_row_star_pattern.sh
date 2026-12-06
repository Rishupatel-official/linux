#!/usr/bin/env bash
for ((row=1; row<=4; row++)); do
    for ((column=1; column<=row; column++)); do
        printf '* '
    done
    printf '\n'
done
