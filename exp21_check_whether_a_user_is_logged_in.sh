#!/usr/bin/env bash
read -r -p "Enter a user name: " username
if [[ -z $username ]]; then
    echo "User name cannot be empty."
    exit 1
fi
if who | awk -v user="$username" '$1 == user { found = 1 } END { exit !found }'; then
    printf '%s is currently logged in.\n' "$username"
else
    printf '%s is not currently logged in.\n' "$username"
fi
