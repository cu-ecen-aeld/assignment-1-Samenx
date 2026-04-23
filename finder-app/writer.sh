#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: Two arguments required"
    exit 1
fi

writefile="$1"
writestr="$2"

dirpath="$(dirname "$writefile")"

mkdir -p "$dirpath" || {
    echo "Error: Could not create directory"
    exit 1
}

echo "$writestr" > "$writefile" || {
    echo "Error: Could not create file"
    exit 1
}
