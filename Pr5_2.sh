#!/bin/bash

file="text.txt"

sed 's/[[:punct:]]//g' "$file" | tr 'A-Z' 'a-z' > clean.txt
awk '{for(i=1;i<=NF;i++) w[$i]++} END{for(i in w) print w[i], i}' clean.txt | sort -nr | head -5 > top5.txt

for word in $(awk '{print $2}' top5.txt); do
    curl "https://api.dictionaryapi.dev/api/v2/entries/en/$word"
done