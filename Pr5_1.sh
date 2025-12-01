#!/bin/bash

file="$1"

awk '{print $1, $9}' "$file" > status_codes.txt
sed 's/ 4[0-9][0-9]/ CLIENT_ERROR/' status_codes.txt > errors.log

for ip in $(awk '{print $1}' status_codes.txt | sort | uniq); do
    grep -w "$ip" status_codes.txt | wc -l
done