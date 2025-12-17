#!/bin/bash

#----------------------------------------------------------------
# File name: Q04_countdown_timer.sh
# Purpose: Countdown timer using user input (seconds)
# Author: Ritik Madan
#----------------------------------------------------------------

set -euo pipefail

read -p "enter duration in seconds:" DURATION

if [[ -z "$DURATION" || ! "$DURATION" =~ ^[0-9]+$ ]]; then
     echo "Error: Please enter a positive number. "
     exit 1
fi

if (( DURATION == 0 )); then
     echo "Countdown duration must be greater than zero"
     exit 1
fi

echo
echo "Starting countdown"
echo

while (( DURATION > 0 )); do
    echo "Time remaining: ${DURATION} seconds"
    sleep 1
    ((DURATION--))
done

echo
echo "countdown complete"
