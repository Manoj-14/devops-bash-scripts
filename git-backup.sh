#!/bin/bash

set -euo pipefail

REPO_DIR=$1

if [ -z $REPO_DIR ]; then
    echo "Please mention the repo path"
elif [ -d $REPO_DIR ]; then
    cd $REPO_DIR
    echo "Pulling latest changes"
    git checkout master
    git pull origin master
    echo "code updated"
else
    echo "Directory not found hence cloning the repo..."
    git clone https://github.com/Manoj-14/demo.git    
fi