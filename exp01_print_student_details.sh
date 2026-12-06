#!/usr/bin/env bash
read -r -p "Enter your name: " name
read -r -p "Enter program name: " program
read -r -p "Enter enrolment number: " enrolment
printf '\nName: %s\nProgram: %s\nEnrolment number: %s\n' "$name" "$program" "$enrolment"
