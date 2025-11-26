#!/bin/bash

set -e

FOLDER_PATH=$1
NUM_OF_FILES=$2

COUNT=1

if [ -d "$FOLDER_PATH" ]; then 
    cd "$FOLDER_PATH"
    while [ $COUNT -le $NUM_OF_FILES ]; do
        touch "file${COUNT}.txt"
        ((COUNT++))
    done

else
    echo "Folder ${FOLDER_PATH}  not found"
fi

