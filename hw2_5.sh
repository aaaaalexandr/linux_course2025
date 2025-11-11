#!/bin/bash

name_of_file=$1

if [ -f "$name_of_file" ]; then
    touch "open_file_${name_of_file}.sh"
    echo 'cat "$(pwd)/'"$name_of_file"'"' > "open_file_${name_of_file}.sh"
else
    echo "Файл $name_of_file не найден"
fi