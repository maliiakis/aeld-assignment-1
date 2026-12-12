#!/bin/bash

writefile=$1
writestr=$2

if [ -z "$writefile" ] || [ -z "$writestr" ]
then
    echo "parameters above were not specified" 
    exit 1
fi

if ! mkdir -p "$(dirname "$writefile")"
then
    echo "could not create the directory path"
    exit 1
fi

if [ -w "$writefile" ]
then
    if ! echo "$writestr" > "$writefile"
    then
        echo "file could not be written."
        exit 1
    fi
else 
    if ! echo "$writestr" > "$writefile"
    then
        echo "file could not create or there is no write permission."
        exit 1
    fi
fi