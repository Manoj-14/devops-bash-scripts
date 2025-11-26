#!/bin/bash

FOLDER=./logs
NUM_OF_LOG_FILE=$1

for (( i=0 ; i < $NUM_OF_LOG_FILE ; i++ )); do
    cp app-log.log "${FOLDER}/app-log${i}.log"
done