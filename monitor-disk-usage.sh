#!/bin/bash

set -euo pipefail

THRESHOLD_VALUE=30
LOG_FILE=./demo-app-log.log

if [ ! -f "$LOG_FILE" ]; then 
    echo "log file not found"
    exit 0;
fi

# 'df -h' gets disk usage
# 'grep -vE' excludes 'Filesystem|tmpfs|cdrom' to allow focusing on real disks
# 'awk' usage:
# $(NF-1) selects the 2nd to last field (Use%) - Works on both Linux & Windows Git Bash
# $(NF) last column selects the Filesystem name

df -H | grep -ivE "^FileSystem|tmpfs|cdrom" | awk '{ print $(NF-1) " " $(NF) }' | while read output;
do
    usage=$(echo $output | awk '{ print $1 }' | cut -d'%' -f1)
    partition=$(echo "$output" | awk '{ print $2 }')

    if [ $usage -gt $THRESHOLD_VALUE ]; then 
        echo "Running out of space on partition ${partition} with ${usage}% of usage on $(hostname) system as on $(date)"
    fi
done
