#!/bin/bash

LOG_FILE=$1

if [ -z "LOG_FILE" ]; then
    echo "usage $0 <log_file>"
    exit 1;
fi

ERROR_FILE=error.log
WARNING_FILE=warning.log

grep "ERROR" "$LOG_FILE" > "$ERROR_FILE"
grep "WARN" "$LOG_FILE" > "$WARNING_FILE"

echo "Extraction complete please check ${ERROR_FILE} and ${WARNING_FILE}"