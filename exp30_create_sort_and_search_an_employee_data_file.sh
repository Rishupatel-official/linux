#!/usr/bin/env bash
file=employee
if [[ -e $file ]]; then
    read -r -p "The file employee already exists. Replace it? (y/N): " answer
    case $answer in
        y|Y|yes|YES) ;;
        *) echo "Keeping the existing file."; exit 0 ;;
    esac
fi
: > "$file" || { echo "Could not create employee file."; exit 1; }
echo "Enter employee records. Leave Emp Code blank when finished."
while true; do
    read -r -p "Emp Code: " code
    [[ -z $code ]] && break
    read -r -p "Emp Name: " name
    read -r -p "Grade: " grade
    read -r -p "Years of experience (whole number): " years
    read -r -p "Basic pay (number, optional decimal): " pay
    if [[ -z $name || -z $grade || $code == *'|'* || $name == *'|'* || $grade == *'|'* ]]; then
        echo "Code, name, and grade must be non-empty and must not contain |. Try again."
        continue
    fi
    if [[ ! $years =~ ^(0|[1-9][0-9]*)$ || ! $pay =~ ^(0|[1-9][0-9]*)(\.[0-9]+)?$ ]]; then
        echo "Experience and basic pay must be non-negative numbers. Try again."
        continue
    fi
    printf '%s|%s|%s|%s|%s\n' "$code" "$name" "$grade" "$years" "$pay" >> "$file"
done
if [[ ! -s $file ]]; then
    echo "No employee records were entered."
    exit 0
fi
printf '\nSorted by employee code:\n'
sort -t '|' -k1,1 "$file"
printf '\nSorted by employee name:\n'
sort -t '|' -k2,2f "$file"
printf '\nSorted by decreasing basic pay:\n'
sort -t '|' -k5,5nr "$file"
printf '\nSorted by increasing years of experience:\n'
sort -t '|' -k4,4n "$file"
printf '\nEmployees whose name contains Smith (case-insensitive):\n'
awk -F '|' 'index(tolower($2), "smith") > 0' "$file"
