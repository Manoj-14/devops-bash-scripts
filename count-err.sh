#!/bin/bash

set -euo pipefail

LOG_FILE=$1

if [ -f $LOG_FILE ]; then
    ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
    if [ $ERROR_COUNT -gt 0 ]; then
        echo "FOUND $ERROR_COUNT error in $LOG_FILE"
    else
        echo "0 errors found in $LOG_FILE" 
    fi
else
    echo "$LOG_FILE not found" 
fi