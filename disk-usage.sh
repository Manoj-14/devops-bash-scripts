#!/bin/bash

set -euo pipefail

USAGE=$(df -h / | grep / | awk '{ print $6 }' | sed 's/%//g')

THRESHOLD=80

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "CRITICAL: Disk usage is at ${USAGE}% on server $(hostname)"
    # In a real scenario, you might add: mail -s "Disk Alert" admin@example.com
else
    echo "OK: Disk usage is at ${USAGE}%"
fi