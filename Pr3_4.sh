#!/bin/bash

directory_with_files="$1"
output_file="/Users/rosa_canina/Desktop/review.txt"

> "$output_file"

total_files=$(find "$directory_with_files" -type f | wc -l)

total_size=$(find "$directory_with_files" -type f -exec du -cb {} + 2>/dev/null | tail -1 | cut -f1)

echo "Всего файлов: $total_files" >> "$output_file"
echo "Общий размер (байт): $total_size" >> "$output_file"
echo "" >> "$output_file"
echo "Количество файлов по типам:" >> "$output_file"

find "$directory_with_files" -type f | sed 's/.*\.//' | sort | uniq -c | sort -nr >> "$output_file"
