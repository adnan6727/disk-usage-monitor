#!/bin/bash

df -h | awk 'NR>1 {print $5 " " $1}' | while read output;
do
        usage=$(echo "$output" | awk '{print $1}' | cut -d'%' -f1)
        file_sys=$(echo "$output" | awk '{print $2}')

        if [ "$usage" -ge 95 ]
        then
                echo "CRITICAL ALERT! Immediate action required."
                echo "Filesystem: $file_sys"
                echo "Disk Usage: $usage%"

        elif [ "$usage" -ge 90 ]
        then
                echo "Critical: $file_sys usage is $usage%"

        elif [ "$usage" -ge 70 ]
        then
                echo "Warning: $file_sys usage is $usage%"

        else
                echo "Normal: $file_sys usage is $usage%"
        fi
done
