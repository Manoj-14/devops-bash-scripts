#!/bin/bash

DANGLING_IMAGES=$(docker images -f "dangling=true" -q)
if [ -z "$DANGLING_IMAGES" ]; then
    echo "No Dangling images found"
else
    echo "Dangling image Id's are ${DANGLING_IMAGES}"
    echo "Removing dangling images..."
    docker rmi $DANGLING_IMAGES
    echo "Clean Up completed"
fi