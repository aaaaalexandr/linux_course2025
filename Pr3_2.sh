#!/bin/bash

path=$1
for f in "$path"/*.txt; do
    filename=$(basename "$f")
    cp "$f" "$path/16.10.2025_$filename"
done