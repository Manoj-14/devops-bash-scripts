#!/bin/bash

DATE=$(date +%F)
TARGET_DIR=./demo-dir

for FILE in "$TARGET_DIR"/*.txt; do

    [ -f "$FILE" ] || continue ;

    mv "$FILE" "${FILE%.txt}_${DATE}.txt"
done