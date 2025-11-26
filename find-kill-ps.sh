#find and kill process
#!/bin/bash

set -uo pipefail

PROCESS_NAME=$1

PID=$(ps aux | grep -i "$PROCESS_NAME" | awk '{ print $1 }')


if [ -z "$PID" ]; then
    echo "${PROCESS_NAME} not found"
else
    echo "Killing process ${PROCESS_NAME} with PID ${PID}"
    kill "$PID"
fi
