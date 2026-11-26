#!/bin/bash
read -p "What's your name? " name
echo "Hi, $name!"

usage=$(df / | tail -1 | awk '{print $5}' | tr -d '%')

if [ "$usage" -gt 80 ]; then
    echo "Warning: disk is ${usage}% full!"
else
    echo "Disk is fine at ${usage}%."
fi

for i in 1 2 3; do
    echo "Counting: $i"
done
