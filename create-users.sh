#!/bin/bash

CSV_FILE=users.csv

tail -n +2 "$CSV_FILE" | while read line; do
    echo "$line"
    username=$( echo $line | cut -d"," -f1 )
    password=$( echo $line | cut -d"," -f2 )

    echo "username ${username}"
    echo "password ${password}"
    echo "-----------------------------"
done