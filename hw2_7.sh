#!/bin/bash

file=$1

if [ ! -e "$file" ]; then
    echo "Ошибка: Файл или директория '$file' не существует"
    exit 1
fi

if [ -d "$file" ]; then
    echo "Это директория. Содержимое:"
    ls -lah "$file"
else
    echo "Это файл. Подробная информация:"
    ls -la "$file"
    echo
    line_count=$(wc -l < "$file")
    echo "Число строк в файле: $line_count"
fi