#!/bin/bash

set -eu

DIR_PATH=$1

if [ -d $DIR_PATH ]; then 
    FILES=$(find "$DIR_PATH" -type f )


    if [ -z "$FILES" ]; then 
        echo "No files to delete"
        exit 0;
    fi

    echo "Deleting files .."
    echo "$FILES"
    find "$DIR_PATH" -type f -exec rm {} \;
    echo "Files deleted !"
else
    echo "Folder not found"
fi