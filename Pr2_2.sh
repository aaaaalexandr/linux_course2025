#!/bin/bash

way=$1
format1=$2
format2=$3

# Проверяем, что ОБА формата поддерживаются
if [[ $format1 != 'doc' && $format1 != 'txt' && $format1 != 'pdf' ]] \
 || [[ $format2 != 'doc' && $format2 != 'txt' && $format2 != 'pdf' ]]; then
    echo 'Данный формат файлов не поддерживается. Список поддерживаемых форматов: .pdf .txt .doc'
else
    cp "$way" "${way%.*}.$format2"
    rm "$way"
fi