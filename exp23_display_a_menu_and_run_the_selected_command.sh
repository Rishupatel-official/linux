#!/usr/bin/env bash
printf '1. ls\n2. pwd\n3. ls -l\n4. ps -fe\n'
read -r -p "Choose an option (1-4): " choice
case $choice in
    1) ls ;;
    2) pwd ;;
    3) ls -l ;;
    4) ps -fe ;;
    *) echo "Invalid option."; exit 1 ;;
esac
