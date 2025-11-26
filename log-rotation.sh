#!/bin/bash

LOG_DIR=./logs

if [ ! -d $LOG_DIR ]; then
    echo "${LOG_DIR} is not a dir"
    exit 1;
fi

find "$LOG_DIR" -type f -name "*log" -mtime +7 -mtime -30 -exec gzip -f {} \; -exec echo "Log files are zipped {}"sudo;

