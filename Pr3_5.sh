#!/bin/bash

file="$1"
threshold="$2"

awk -v t="$threshold" '$2 > t { print $0 }' "$file"

