#!/bin/bash

filesdir=$1
searchstr=$2

if [ -z "$filesdir" ] || [ -z "$searchstr" ]
then
    echo "parameters above were not specified" 
    exit 1
fi

if [ ! -d "$filesdir" ]
then
    echo "filesdir does not represent a directory on the filesystem"
    exit 1
fi

x=$(find "$filesdir" -type f | wc -l)
y=$(grep -r "$searchstr" "$filesdir" | wc -l)
echo "The number of files are ${x} and the number of matching lines are ${y}"
